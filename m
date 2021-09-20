From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to render any project in Kdenlive
Date: Mon, 20 Sep 2021 13:03:32 +0000
Message-ID: <120315.c922907288@nixpkgs.nixlore.dev>
In-Reply-To: <120315@nixpkgs.nixlore.dev>
References: <120315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120315#issuecomment-922907288
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is still present for me, even with a recent system (my whole system is running `45fc7d4a35c` from 7 july, so after the comment of dorondebar, and I also tried to install Kdenlive from `af1d88310d37` which is from today)... I tried the following:
```
$ mkdir /tmp/a
$ cd /tmp/a
$ wget https://user-images.githubusercontent.com/2164118/115846519-48abe400-a422-11eb-9c88-af1d88310d37.mp4
$ nix-shell -p kdenlive -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/f5d66f8fcf9fc6352f98b4b04bb0bc0907a67e2b.tar.gz
$ kdenlive
[...]
```
Then, on the new project, drag/drop the file /tmp/a/1158[...].mp4 in the V1/A1 line, drag to the leftmost part to start at the beginning of the file, and click on "Switch profile" to ensure the profile is the good one. Save the project under /tmp/a/a.kdenlive, then Project > Render a file /tmp/a/a.mp4 (preset Generic).
![image](https://user-images.githubusercontent.com/2164118/134005930-0c4c4fb1-abc2-4054-9128-1dca597e47a4.png)

After a few seconds, it crashes with the errors:

![image](https://user-images.githubusercontent.com/2164118/134006001-0e362229-97d5-4739-bb12-858da547051e.png)
```
Rendering of /tmp/a/a.mp4 crashed

[mp4 @ 0x7fc74c000f40] Using AVStream.codec to pass codec parameters to muxers is deprecated, use AVStream.codecpar instead.
[mp4 @ 0x7fc74c000f40] Using AVStream.codec to pass codec parameters to muxers is deprecated, use AVStream.codecpar instead.
[mp4 @ 0x7fc74c000f40] Timestamps are unset in a packet for stream 1. This is deprecated and will stop working in the future. Fix your code to set the timestamps properly [mp4 @ 0x7fc74c000f40] Encoder did not produce proper pts, making some up.
```
if I checked again the console, I get many lines, including:
```
=== /// CANNOT ACCESS SPEECH DICTIONARIES FOLDER
No LADSPA plugins were found!

Check your LADSPA_PATH environment variable.
=================BUILDING PROFILE REPOSITORY

========================
Invalid metadata for  "jack"
Failed to parse "jack"
Invalid metadata for  "audiochannels"
Failed to parse "audiochannels"
Invalid metadata for  "audioconvert"
Failed to parse "audioconvert"
Invalid metadata for  "imageconvert"
Failed to parse "imageconvert"
Invalid metadata for  "avcolour_space"
Failed to parse "avcolour_space"
Invalid metadata for  "avcolor_space"
Failed to parse "avcolor_space"
Invalid metadata for  "avdeinterlace"
Failed to parse "avdeinterlace"
Invalid metadata for  "swscale"
Failed to parse "swscale"
Invalid metadata for  "swresample"
Failed to parse "swresample"
Invalid metadata for  "telecide"
Failed to parse "telecide"
Invalid metadata for  "deinterlace"
Failed to parse "deinterlace"
Invalid metadata for  "glsl.manager"
Failed to parse "glsl.manager"
Invalid metadata for  "movit.convert"
Failed to parse "movit.convert"
Invalid metadata for  "movit.crop"
Failed to parse "movit.crop"
Invalid metadata for  "movit.resample"
Failed to parse "movit.resample"
Invalid metadata for  "movit.resize"
Failed to parse "movit.resize"
Unknown asset "avfilter.acompressor"
==== PARSING ABORTED FOR:  "/run/current-system/sw/share/kdenlive/effects/acompressor.xml"
Unknown asset "avfilter.aecho"
==== PARSING ABORTED FOR:  "/run/current-system/sw/share/kdenlive/effects/aecho.xml"
Unknown asset "avfilter.agate"
==== PARSING ABORTED FOR:  "/run/current-system/sw/share/kdenlive/effects/agate.xml"
Unknown asset "autotrack_rectangle"
[...]
==== PARSING ABORTED FOR:  "/nix/store/plp3iqi2vz5j9w1bgpznljlfpb4257kk-kdenlive-21.08.0/share/kdenlive/effects/movit_unsharp_mask.xml"
Unknown asset "region"
==== PARSING ABORTED FOR:  "/nix/store/plp3iqi2vz5j9w1bgpznljlfpb4257kk-kdenlive-21.08.0/share/kdenlive/effects/region.xml"
Unknown asset "timewarp"
==== PARSING ABORTED FOR:  "/nix/store/plp3iqi2vz5j9w1bgpznljlfpb4257kk-kdenlive-21.08.0/share/kdenlive/effects/speed.xml"
Unknown asset "opencv.tracker"
==== PARSING ABORTED FOR:  "/nix/store/plp3iqi2vz5j9w1bgpznljlfpb4257kk-kdenlive-21.08.0/share/kdenlive/effects/tracker.xml"
Unknown asset "opencv.tracker"
==== PARSING ABORTED FOR:  "/nix/store/plp3iqi2vz5j9w1bgpznljlfpb4257kk-kdenlive-21.08.0/share/kdenlive/effects/tracker.xml"
Unknown asset "region"
Unknown asset "region"
QQmlEngine::setContextForObject(): Object already has a QQmlContext
QObject::disconnect: Unexpected nullptr parameter
QObject::disconnect: Unexpected nullptr parameter
QObject::disconnect: Unexpected nullptr parameter
QQmlEngine::setContextForObject(): Object already has a QQmlContext
qrc:/qml/timeline.qml:1903:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
=== REG FOCUS:  false
=== REG FOCUS:  false
=== REG FOCUS:  false
qml: TRIGGERING VERTICAL STOP:  42 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  57 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  72 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  83 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  93 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  99 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  105 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  111 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  115 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  117 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  119 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  121 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  122 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  123 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  124 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  125 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  126 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  127 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  128 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  129 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  130 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  129 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  127 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  124 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  120 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  117 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  114 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  111 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  109 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  107 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  105 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  104 , SCROLL:  0 SCH: 245
=== GOT DROPPED FILED:  ("file:///tmp/a/115846519-48abe400-a422-11eb-9c88-af1d88310d37.mp4") 
======
/////////// createClipFromFile "/tmp/a/115846519-48abe400-a422-11eb-9c88-af1d88310d37.mp4" "-1"
=== GOT DROPPED MIME:  "video/mp4"
/////////// final xml "<producer _checkProfile=\"1\">\n <property name=\"resource\">/tmp/a/115846519-48abe400-a422-11eb-9c88-af1d88310d37.mp4</property>\n</producer>\n"
========== STARTING TASK FOR:  2
============STARTING LOAD TASK FOR:  "/tmp/a/115846519-48abe400-a422-11eb-9c88-af1d88310d37.mp4" 

:::::::::::::::::::
################### ProjectClip::setproducer
################### ClipController::updateProducer
################### ClipController::addmasterproducer
===== 
READY FOR THUMB ClipType::Unknown 

=========
===== 
SEEKING THUMB PROD

=========
========== STARTING TASK FOR:  2
 TESTING AUDIO CACHE :  "/home/leo/.cache/kdenlive/1632142440673/audiothumbs/48af18bf95d6c827a867e3e6d8b04c2b_1_25_audio.png"
=== GOT THUMB FOR:  -1 x -1
=======

SETTING AUDIO DATA IN MON
QTextCursor::setPosition: Position '1' out of range
==== TESTING SELECTION END ANCHOR FROM:  -1  , MIN:  1
==== TESTING SELECTION END ANCHOR FROM:  0  , WORD:  ""
==== END POS SELECTION FOR:  ""  =  ""
==== GOT LAST FRAME:  0
=== ANCHORAs FOR :  0 ,  "" - ""  AT POS:  0
MUTEX LOCK!!!!!!!!!!!! setmodel
MUTEX UNLOCK!!!!!!!!!!!! setmodel
MUTEX LOCK!!!!!!!!!!!! loadEffects COUNT:  0
TRACK NOT IN TARGET :  2  =  (2)
callback  "2"   3 , MAXIMUM SPACE:  -1
// GET TIMELINE PROD FOR STREAM:  -1
==== BUILT CLIP STREAM:  1
REGISTRATION  5 ptr count 4
============= CLONED CLIP: 

 "<?xml version=\"1.0\" encoding=\"utf-8\"?>\n<mlt LC_NUMERIC=\"C\" version=\"7.0.0\" parent=\"producer0\" in=\"0\" out=\"25\"><producer id=\"producer0\" in=\"0\" out=\"25\"><property name=\"length\">26</property><property name=\"eof\">pause</property><property name=\"resource\">/tmp/a/115846519-48abe400-a422-11eb-9c88-af1d88310d37.mp4</property><property name=\"seekable\">1</property><property name=\"aspect_ratio\">1</property><property name=\"audio_index\">1</property><property name=\"video_index\">0</property><property name=\"mute_on_pause\">0</property><property name=\"mlt_service\">avformat-novalidate</property><property name=\"kdenlive:clipname\"></property><property name=\"kdenlive:folderid\">-1</property><property name=\"kdenlive:id\">2</property><property name=\"kdenlive:file_size\">425290</property><property name=\"kdenlive:file_hash\">48af18bf95d6c827a867e3e6d8b04c2b</property><property name=\"kdenlive:audio_max1\">8</property></producer></mlt>\n" 

======================
// EFFECT  0  :  deinterlace
// EFFECT  1  :  fieldorder
// EFFECT  2  :  crop
// EFFECT  3  :  swscale
// EFFECT  4  :  resize
// EFFECT  5  :  swresample
// EFFECT  6  :  resample
// EFFECT  7  :  avcolor_space
// EFFECT  8  :  audioconvert
qml: loaded clip:  216 , ID:  5 , index:  1 , TYPE: AV
qml: loaded clip with Astream:  1
// GET TIMELINE PROD FOR STREAM:  1
==== BUILT CLIP STREAM:  1
REGISTRATION  6 ptr count 4
============= CLONED CLIP: 

 "<?xml version=\"1.0\" encoding=\"utf-8\"?>\n<mlt LC_NUMERIC=\"C\" version=\"7.0.0\" parent=\"producer0\" in=\"0\" out=\"25\"><producer id=\"producer0\" in=\"0\" out=\"25\"><property name=\"length\">26</property><property name=\"eof\">pause</property><property name=\"resource\">/tmp/a/115846519-48abe400-a422-11eb-9c88-af1d88310d37.mp4</property><property name=\"seekable\">1</property><property name=\"aspect_ratio\">1</property><property name=\"audio_index\">1</property><property name=\"video_index\">0</property><property name=\"mute_on_pause\">0</property><property name=\"mlt_service\">avformat-novalidate</property><property name=\"kdenlive:clipname\"></property><property name=\"kdenlive:folderid\">-1</property><property name=\"kdenlive:id\">2</property><property name=\"kdenlive:file_size\">425290</property><property name=\"kdenlive:file_hash\">48af18bf95d6c827a867e3e6d8b04c2b</property><property name=\"kdenlive:audio_max1\">8</property></producer></mlt>\n" 

======================
// EFFECT  0  :  deinterlace
// EFFECT  1  :  fieldorder
// EFFECT  2  :  crop
// EFFECT  3  :  swscale
// EFFECT  4  :  resize
// EFFECT  5  :  swresample
// EFFECT  6  :  resample
// EFFECT  7  :  avcolor_space
// EFFECT  8  :  audioconvert
qml: loaded clip:  216 , ID:  6 , index:  2 , TYPE: AV
qml: loaded clip with Astream:  1
==========GROUPING ITEMS:  2
TRACK NOT IN TARGET :  2  =  (2)
-----
// SHOW KEYFRAMES:  true
MUTEX LOCK!!!!!!!!!!!! setmodel
MUTEX UNLOCK!!!!!!!!!!!! setmodel
MUTEX LOCK!!!!!!!!!!!! loadEffects COUNT:  0
qml: TRIGGERING VERTICAL STOP:  167 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  167 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  167 , SCROLL:  0 SCH: 245
qml: TRIGGERING VERTICAL STOP:  167 , SCROLL:  0 SCH: 245
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
qml: TRIGGERING VERTICAL STOP:  167 , SCROLL:  0 SCH: 245
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
qml: TRIGGERING VERTICAL STOP:  167 , SCROLL:  0 SCH: 245
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
qml: TRIGGERING VERTICAL STOP:  168 , SCROLL:  0 SCH: 245
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
qml: TRIGGERING VERTICAL STOP:  168 , SCROLL:  0 SCH: 245
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
qml: TRIGGERING VERTICAL STOP:  168 , SCROLL:  0 SCH: 245
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
qml: TRIGGERING VERTICAL STOP:  168 , SCROLL:  0 SCH: 245
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
qml: TRIGGERING VERTICAL STOP:  168 , SCROLL:  0 SCH: 245
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
qml: TRIGGERING VERTICAL STOP:  165 , SCROLL:  0 SCH: 245
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
qml: TRIGGERING VERTICAL STOP:  163 , SCROLL:  0 SCH: 245
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
qml: TRIGGERING VERTICAL STOP:  159 , SCROLL:  0 SCH: 245
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
==== CLIP DOES NOT HAVE A START MIX!!!!!!!!
qml: ENDING DRAG!!!!!!!!!!!!!!!!!!!!!!

========== READY FOR TASK DELETION ON:  2
========== READY FOR TASK DELETION ON:  2
========== STARTING TASK FOR:  2
============STARTING LOAD TASK FOR:  "/tmp/a/115846519-48abe400-a422-11eb-9c88-af1d88310d37.mp4" 

:::::::::::::::::::
===== 
READY FOR THUMB ClipType::AV 

=========
===== 
SEEKING THUMB PROD

=========
################### ProjectClip::setproducer
################### ClipController::updateProducer
// replace finished:  "2"  :  /tmp/a/115846519-48abe400-a422-11eb-9c88-af1d88310d37.mp4
========== STARTING TASK FOR:  2
 TESTING AUDIO CACHE :  "/home/leo/.cache/kdenlive/1632142440673/audiothumbs/48af18bf95d6c827a867e3e6d8b04c2b_1_29_audio.png"
=======

SETTING AUDIO DATA IN MON
=== GOT THUMB FOR:  -1 x -1
QTextCursor::setPosition: Position '1' out of range
==== TESTING SELECTION END ANCHOR FROM:  -1  , MIN:  1
==== TESTING SELECTION END ANCHOR FROM:  0  , WORD:  ""
==== END POS SELECTION FOR:  ""  =  ""
==== GOT LAST FRAME:  0
=== ANCHORAs FOR :  0 ,  "" - ""  AT POS:  0
TRACK NOT IN TARGET :  2  =  ()
TRACK NOT IN TARGET :  2  =  (2)
=== GOT ACTIVE STREAMS:  (1)
============= CLONED CLIP: 

 "<?xml version=\"1.0\" encoding=\"utf-8\"?>\n<mlt LC_NUMERIC=\"C\" version=\"7.0.0\" parent=\"producer0\" in=\"0\" out=\"30\"><producer id=\"producer0\" in=\"0\" out=\"30\"><property name=\"length\">31</property><property name=\"eof\">pause</property><property name=\"resource\">/tmp/a/115846519-48abe400-a422-11eb-9c88-af1d88310d37.mp4</property><property name=\"audio_index\">1</property><property name=\"video_index\">0</property><property name=\"mute_on_pause\">0</property><property name=\"mlt_service\">avformat-novalidate</property><property name=\"seekable\">1</property><property name=\"aspect_ratio\">1</property><property name=\"kdenlive:clipname\"></property><property name=\"kdenlive:folderid\">-1</property><property name=\"kdenlive:id\">2</property><property name=\"kdenlive:file_size\">425290</property><property name=\"kdenlive:file_hash\">48af18bf95d6c827a867e3e6d8b04c2b</property><property name=\"kdenlive:audio_max1\">8</property></producer></mlt>\n" 

======================
// EFFECT  0  :  deinterlace
// EFFECT  1  :  fieldorder
// EFFECT  2  :  crop
// EFFECT  3  :  swscale
// EFFECT  4  :  resize
// EFFECT  5  :  swresample
// EFFECT  6  :  resample
// EFFECT  7  :  avcolor_space
// EFFECT  8  :  audioconvert
----------
-----------
// ADJUSTING EFFECT LENGTH, LOGUNDO  true ,  0 / 0 - 30 ,  31
qml: loaded clip:  0 , ID:  5 , index:  1 , TYPE: AV
qml: loaded clip with Astream:  1
============= CLONED CLIP: 

 "<?xml version=\"1.0\" encoding=\"utf-8\"?>\n<mlt LC_NUMERIC=\"C\" version=\"7.0.0\" parent=\"producer0\" in=\"0\" out=\"30\"><producer id=\"producer0\" in=\"0\" out=\"30\"><property name=\"length\">31</property><property name=\"eof\">pause</property><property name=\"resource\">/tmp/a/115846519-48abe400-a422-11eb-9c88-af1d88310d37.mp4</property><property name=\"audio_index\">1</property><property name=\"video_index\">0</property><property name=\"mute_on_pause\">0</property><property name=\"mlt_service\">avformat-novalidate</property><property name=\"seekable\">1</property><property name=\"aspect_ratio\">1</property><property name=\"kdenlive:clipname\"></property><property name=\"kdenlive:folderid\">-1</property><property name=\"kdenlive:id\">2</property><property name=\"kdenlive:file_size\">425290</property><property name=\"kdenlive:file_hash\">48af18bf95d6c827a867e3e6d8b04c2b</property><property name=\"kdenlive:audio_max1\">8</property></producer></mlt>\n" 

======================
// EFFECT  0  :  deinterlace
// EFFECT  1  :  fieldorder
// EFFECT  2  :  crop
// EFFECT  3  :  swscale
// EFFECT  4  :  resize
// EFFECT  5  :  swresample
// EFFECT  6  :  resample
// EFFECT  7  :  avcolor_space
// EFFECT  8  :  audioconvert
----------
-----------
// ADJUSTING EFFECT LENGTH, LOGUNDO  true ,  0 / 0 - 30 ,  31
qml: loaded clip:  0 , ID:  6 , index:  2 , TYPE: AV
qml: loaded clip with Astream:  1
TRACK NOT IN TARGET :  2  =  (2)
=== REG FOCUS:  true
qml: item not found
=== REG FOCUS:  true
qml: item not found
---
formats:
  - a64
  - ac3
  - adts
  - adx
  - aiff
  - alp
  - amr
  - amv
  - apm
  - apng
  - aptx
  - aptx_hd
  - argo_asf
  - asf
  - ass
  - ast
  - asf_stream
  - au
  - avi
  - avm2
  - avs2
  - bit
  - caf
  - cavsvideo
  - codec2
  - codec2raw
  - crc
  - dash
  - data
  - daud
  - dirac
  - dnxhd
  - dts
  - dv
  - eac3
  - f4v
  - ffmetadata
  - fifo
  - fifo_test
  - filmstrip
  - fits
  - flac
  - flv
  - framecrc
  - framehash
  - framemd5
  - g722
  - g723_1
  - g726
  - g726le
  - gif
  - gsm
  - gxf
  - h261
  - h263
  - h264
  - hash
  - hds
  - hevc
  - hls
  - ico
  - ilbc
  - image2
  - image2pipe
  - ipod
  - ircam
  - ismv
  - ivf
  - jacosub
  - kvag
  - latm
  - lrc
  - m4v
  - md5
  - matroska
  - matroska
  - microdvd
  - mjpeg
  - mlp
  - mmf
  - mov
  - mp2
  - mp3
  - mp4
  - mpeg
  - vcd
  - mpeg1video
  - dvd
  - svcd
  - mpeg2video
  - vob
  - mpegts
  - mpjpeg
  - mxf
  - mxf_d10
  - mxf_opatom
  - null
  - nut
  - oga
  - ogg
  - ogv
  - oma
  - opus
  - alaw
  - mulaw
  - vidc
  - f64be
  - f64le
  - f32be
  - f32le
  - s32be
  - s32le
  - s24be
  - s24le
  - s16be
  - s16le
  - s8
  - u32be
  - u32le
  - u24be
  - u24le
  - u16be
  - u16le
  - u8
  - psp
  - rawvideo
  - rm
  - roq
  - rso
  - rtp
  - rtp_mpegts
  - rtsp
  - sap
  - sbc
  - scc
  - film_cpk
  - segment
  - stream_segment,ssegment
  - singlejpeg
  - smjpeg
  - smoothstreaming
  - sox
  - spx
  - spdif
  - srt
  - streamhash
  - sup
  - swf
  - tee
  - 3g2
  - 3gp
  - mkvtimestamp_v2
  - truehd
  - tta
  - ttml
  - uncodedframecrc
  - vc1
  - vc1test
  - voc
  - w64
  - wav
  - webm
  - webm_dash_manifest
  - webm_chunk
  - webp
  - webvtt
  - wtv
  - wv
  - yuv4mpegpipe
  - alsa
  - fbdev
  - oss
  - pulse
  - sdl,sdl2
  - video4linux2,v4l2
...
---
audio_codecs:
  - comfortnoise
  - s302m
  - aac
  - ac3
  - ac3_fixed
  - alac
  - aptx
  - aptx_hd
  - dca
  - eac3
  - flac
  - g723_1
  - mlp
  - mp2
  - mp2fixed
  - nellymoser
  - opus
  - real_144
  - sbc
  - sonic
  - sonicls
  - truehd
  - tta
  - vorbis
  - wavpack
  - wmav1
  - wmav2
  - pcm_alaw
  - pcm_dvd
  - pcm_f32be
  - pcm_f32le
  - pcm_f64be
  - pcm_f64le
  - pcm_mulaw
  - pcm_s8
  - pcm_s8_planar
  - pcm_s16be
  - pcm_s16be_planar
  - pcm_s16le
  - pcm_s16le_planar
  - pcm_s24be
  - pcm_s24daud
  - pcm_s24le
  - pcm_s24le_planar
  - pcm_s32be
  - pcm_s32le
  - pcm_s32le_planar
  - pcm_s64be
  - pcm_s64le
  - pcm_u8
  - pcm_u16be
  - pcm_u16le
  - pcm_u24be
  - pcm_u24le
  - pcm_u32be
  - pcm_u32le
  - pcm_vidc
  - roq_dpcm
  - adpcm_adx
  - adpcm_argo
  - g722
  - g726
  - g726le
  - adpcm_ima_amv
  - adpcm_ima_alp
  - adpcm_ima_apm
  - adpcm_ima_qt
  - adpcm_ima_ssi
  - adpcm_ima_wav
  - adpcm_ms
  - adpcm_swf
  - adpcm_yamaha
  - libmp3lame
  - libopus
  - libspeex
  - libvorbis
...
---
video_codecs:
  - a64multi
  - a64multi5
  - alias_pix
  - amv
  - apng
  - asv1
  - asv2
  - avrp
  - avui
  - ayuv
  - bmp
  - cfhd
  - cinepak
  - cljr
  - dnxhd
  - dpx
  - dvvideo
  - exr
  - ffv1
  - ffvhuff
  - fits
  - flashsv
  - flashsv2
  - flv
  - gif
  - h261
  - h263
  - h263p
  - huffyuv
  - jpeg2000
  - jpegls
  - ljpeg
  - magicyuv
  - mjpeg
  - mpeg1video
  - mpeg2video
  - mpeg4
  - msmpeg4v2
  - msmpeg4
  - msvideo1
  - pam
  - pbm
  - pcx
  - pfm
  - pgm
  - pgmyuv
  - png
  - ppm
  - prores
  - prores_aw
  - prores_ks
  - qtrle
  - r10k
  - r210
  - rawvideo
  - roqvideo
  - rpza
  - rv10
  - rv20
  - sgi
  - snow
  - speedhq
  - sunrast
  - svq1
  - targa
  - tiff
  - utvideo
  - v210
  - v308
  - v408
  - v410
  - vc2
  - wrapped_avframe
  - wmv1
  - wmv2
  - xbm
  - xface
  - xwd
  - y41p
  - yuv4
  - zlib
  - zmbv
  - libtheora
  - libvpx
  - libvpx-vp9
  - libx264
  - libx264rgb
  - libx265
  - libxvid
  - h263_v4l2m2m
  - h264_nvenc
  - h264_v4l2m2m
  - h264_vaapi
  - nvenc
  - nvenc_h264
  - nvenc_hevc
  - hevc_nvenc
  - hevc_v4l2m2m
  - hevc_vaapi
  - mjpeg_vaapi
  - mpeg2_vaapi
  - mpeg4_v4l2m2m
  - vp8_v4l2m2m
  - vp8_vaapi
  - vp9_vaapi
...
=== REG FOCUS:  false
=== REG FOCUS:  true
qml: item not found
* CREATED JOB WITH ARGS:  ("/nix/store/jn9msc0k3jy9y1v8za4ibx844ky8y9qz-mlt-7.0.1/bin/melt", "/run/user/1000/kdenlive-uoiVIJ.mlt", "/tmp/a/a.mp4", "-pid:983327", "-out", "30")
starting kdenlive_render process using:  "/nix/store/plp3iqi2vz5j9w1bgpznljlfpb4257kk-kdenlive-21.08.0/bin/kdenlive_render"
Skipped method "slotUpdateDockLocation" : Unregistered input type in parameter list: Qt::DockWidgetArea
Skipped method "slotEditSubtitle" : Type not registered with QtDBus in parameter list: QMap<QString,QString>
Unsupported return type 65 QPixmap in method "grab"
Unsupported return type 65 QPixmap in method "grab"
=== REG FOCUS:  false
```
The most scary error I can see is `==== CLIP DOES NOT HAVE A START MIX!!!!!!!!`, but I've no idea what it means. You can find here the full [/tmp/a zipped folder](https://github.com/NixOS/nixpkgs/files/7195881/a.zip).
