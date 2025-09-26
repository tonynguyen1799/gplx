class Quiz {
  final String id;
  final String licenseTypeCode;
  final List<String> topicIds;
  final String? text;
  final List<String>? answers;
  final int? correctIndex;
  final String? imageUrl;
  final bool isDifficult;
  final String title;
  final int index;
  final String? explanation;
  final String? tip;
  final String? videoUrl;
  final double? totalTime;
  final double? spaceBegin;
  final double? spaceEnd;

  Quiz({
    required this.id,
    required this.licenseTypeCode,
    required this.topicIds,
    this.text,
    this.answers,
    this.correctIndex,
    this.imageUrl,
    this.isDifficult = false,
    required this.title,
    required this.index,
    this.explanation,
    this.tip,
    this.videoUrl,
    this.totalTime,
    this.spaceBegin,
    this.spaceEnd,
  });

  factory Quiz.fromJson(Map<String, dynamic> json) => Quiz(
        id: json['id'],
        licenseTypeCode: json['licenseTypeCode'],
        topicIds: json['topicIds'] != null
            ? List<String>.from(json['topicIds'])
            : (json['topicId'] != null ? [json['topicId']] : []),
        text: json['text'],
        answers: json['answers'] != null ? List<String>.from(json['answers']) : null,
        correctIndex: json['correctIndex'],
        imageUrl: json['imageUrl'],
        isDifficult: json['isDifficult'] == true,
        title: json['title'] ?? '',
        index: json['index'] ?? 0,
        explanation: json['explanation'],
        tip: json['tip'],
        videoUrl: json['videoUrl'],
        totalTime: json['totalTime'] != null ? (json['totalTime'] as num).toDouble() : null,
        spaceBegin: json['spaceBegin'] != null ? (json['spaceBegin'] as num).toDouble() : null,
        spaceEnd: json['spaceEnd'] != null ? (json['spaceEnd'] as num).toDouble() : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'licenseTypeCode': licenseTypeCode,
        'topicIds': topicIds,
        'text': text,
        'answers': answers,
        'correctIndex': correctIndex,
        'imageUrl': imageUrl,
        'isDifficult': isDifficult,
        'title': title,
        'index': index,
        'explanation': explanation,
        'tip': tip,
        'videoUrl': videoUrl,
        'totalTime': totalTime,
        'spaceBegin': spaceBegin,
        'spaceEnd': spaceEnd,
      };
} 