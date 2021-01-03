From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: carla: doesn't build on aarch64
Date: Sun, 03 Jan 2021 00:04:27 +0000
Message-ID: <108273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108273
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`pkgs.carla` doesn't build for aarch64

**To Reproduce**

Try to build `carla` from `nixos-unstable-small` on `aarch64`:

```
carla> Compiling _all.c
carla> Compiling _data.cpp
carla> Compiling audio-gain.c
carla> Compiling bypass.c
carla> Compiling cv-to-audio.c
carla> Compiling lfo.c
carla> Compiling midi-channel-filter.c
carla> Compiling midi-channel-ab.c
carla> Compiling midi-channelize.c
carla> Compiling midi-gain.c
carla> Compiling midi-join.c
carla> Compiling midi-split.c
carla> Compiling midi-to-cv.c
carla> Compiling midi-through.c
carla> Compiling midi-transpose.c
carla> Compiling audio-file.cpp
carla> Compiling bigmeter.cpp
carla> Compiling midi-file.cpp
carla> Compiling midi-pattern.cpp
carla> Compiling notes.cpp
carla> Compiling xycontroller.cpp
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/_all.c.o] Error 1
carla> make[1]: *** Waiting for unfinished jobs....
carla> Compiling rtmempool.c
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/audio-gain.c.o] Error 1
carla> make[1]: *** [Makefile:129: ../../build/native-plugins/Release/_data.cpp.o] Error 1
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/cv-to-audio.c.o] Error 1
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/bypass.c.o] Error 1
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/lfo.c.o] Error 1
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/midi-channel-filter.c.o] Error 1
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> gcc: error: unrecognized command line option '-msse'
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/midi-channel-ab.c.o] Error 1
carla> gcc: error: unrecognized command line option '-msse2'
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/midi-channelize.c.o] Error 1
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/midi-gain.c.o] Error 1
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/midi-split.c.o] Error 1
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/midi-join.c.o] Error 1
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/midi-to-cv.c.o] Error 1
carla> Compiling ad_ffmpeg.c
carla> Compiling JackBridge1.cpp
carla> Compiling ad_plugin.c
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-msse'
carla> Compiling JackBridge2.cpp
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/midi-through.c.o] Error 1
carla> make[1]: *** [Makefile:124: ../../build/native-plugins/Release/midi-transpose.c.o] Error 1
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> Compiling serd.c
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse'
carla> make[1]: *** [Makefile:129: ../../build/native-plugins/Release/audio-file.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse2'
carla> make[1]: *** [Makefile:129: ../../build/native-plugins/Release/midi-file.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> Compiling sord.c
carla> make[1]: *** [Makefile:129: ../../build/native-plugins/Release/bigmeter.cpp.o] Error 1
carla> Compiling hylia.cpp
carla> Compiling sratom.c
carla> Compiling ad_soundfile.c
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> Compiling lilv.c
carla> Compiling juce_audio_processors.cpp
carla> Compiling water.cpp
carla> make[1]: *** [Makefile:129: ../../build/native-plugins/Release/midi-pattern.cpp.o] Error 1
carla> make[1]: *** [Makefile:129: ../../build/native-plugins/Release/notes.cpp.o] Error 1
carla> make[1]: *** [Makefile:129: ../../build/native-plugins/Release/xycontroller.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/native-plugins'
carla> Compiling water.files.cpp
carla> make: *** [Makefile:107: /build/source/build/modules/Release/native-plugins.a] Error 2
carla> make: *** Waiting for unfinished jobs....
carla> Compiling juce_core.cpp
carla> Compiling SFZero.cpp
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> Compiling juce_data_structures.cpp
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:84: ../../../build/rtmempool/Release/rtmempool.c.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/rtmempool'
carla> make: *** [Makefile:157: /build/source/build/modules/Release/rtmempool.a] Error 2
carla> Compiling juce_audio_basics.cpp
carla> Compiling CarlaPlugin.cpp
carla> Compiling juce_graphics.cpp
carla> Compiling juce_gui_extra.cpp
carla> Compiling juce_events.cpp
carla> Compiling juce_gui_basics.cpp
carla> Compiling src/Application.cpp
carla> Compiling RtMidi.cpp
carla> Compiling CarlaPluginInternal.cpp
carla> Compiling CarlaEngine.cpp
carla> Compiling interposer-safe.cpp
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> Compiling CarlaPluginNative.cpp
carla> make[1]: *** [Makefile:47: ../../../build/audio_decoder/Release/ad_ffmpeg.c.o] Error 1
carla> make[1]: *** Waiting for unfinished jobs....
carla> Compiling RtAudio.cpp
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:52: ../../../build/audio_decoder/Release/ad_plugin.c.o] Error 1
carla> make[1]: *** [Makefile:190: ../../build/jackbridge/Release/JackBridge2.cpp.o] Error 1
carla> make[1]: *** Waiting for unfinished jobs....
carla> make[1]: *** [Makefile:185: ../../build/jackbridge/Release/JackBridge1.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/jackbridge'
carla> make: *** [Makefile:101: /build/source/build/modules/Release/jackbridge.a] Error 2
carla> Compiling src/Color.cpp
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> Compiling interposer-jack-x11.cpp
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:113: ../../../build/lilv/Release/sord.c.o] Error 1
carla> make[1]: *** Waiting for unfinished jobs....
carla> make[1]: *** [Makefile:91: ../../../build/lilv/Release/serd.c.o] Error 1
carla> gcc: error: unrecognized command line option '-msse'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> gcc: error: unrecognized command line option '-msse2'
carla> Compiling CarlaEngineClient.cpp
carla> make[1]: *** [Makefile:135: ../../../build/lilv/Release/sratom.c.o] Error 1
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> gcc: error: unrecognized command line option '-msse2'
carla> Compiling CarlaPluginBridge.cpp
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse2'
carla> Compiling interposer-x11.cpp
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:57: ../../../build/audio_decoder/Release/ad_soundfile.c.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/audio_decoder'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> gcc: error: unrecognized command line option '-mfpmath=sse'
carla> make: *** [Makefile:157: /build/source/build/modules/Release/audio_decoder.a] Error 2
carla> make[1]: *** [Makefile:99: ../../../build/water/Release/water.cpp.o] Error 1
carla> make[1]: *** Waiting for unfinished jobs....
carla> make[1]: *** [Makefile:104: ../../../build/water/Release/water.cpp.files.o] Error 1
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: Leaving directory '/build/source/source/modules/water'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:157: ../../../build/lilv/Release/lilv.c.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/lilv'
carla> make[1]: *** [Makefile:47: ../../../build/hylia/Release/hylia.cpp.o] Error 1
carla> make: *** [Makefile:157: /build/source/build/modules/Release/water.a] Error 2
carla> make[1]: Leaving directory '/build/source/source/modules/hylia'
carla> make[1]: *** [Makefile:99: ../../../build/juce_audio_processors/Release/juce_audio_processors.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/juce_audio_processors'
carla> make: *** [Makefile:157: /build/source/build/modules/Release/lilv.a] Error 2
carla> make: *** [Makefile:157: /build/source/build/modules/Release/hylia.a] Error 2
carla> make: *** [Makefile:157: /build/source/build/modules/Release/juce_audio_processors.a] Error 2
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> Compiling src/Geometry.cpp
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:44: ../../../build/sfzero/Release/SFZero.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/sfzero'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make: *** [Makefile:157: /build/source/build/modules/Release/sfzero.a] Error 2
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> make[1]: *** [Makefile:86: ../../../build/juce_core/Release/juce_core.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/juce_core'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> make: *** [Makefile:157: /build/source/build/modules/Release/juce_core.a] Error 2
carla> Compiling CarlaEngineData.cpp
carla> Compiling CarlaPluginLADSPADSSI.cpp
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:91: ../../../build/juce_audio_basics/Release/juce_audio_basics.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/juce_audio_basics'
carla> make[1]: *** [Makefile:82: ../../../build/juce_data_structures/Release/juce_data_structures.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/juce_data_structures'
carla> make: *** [Makefile:157: /build/source/build/modules/Release/juce_audio_basics.a] Error 2
carla> make: *** [Makefile:157: /build/source/build/modules/Release/juce_data_structures.a] Error 2
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> make[1]: *** [Makefile:82: ../../../build/juce_gui_extra/Release/juce_gui_extra.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/juce_gui_extra'
carla> make: *** [Makefile:157: /build/source/build/modules/Release/juce_gui_extra.a] Error 2
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> Compiling src/Image.cpp
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:91: ../../../build/juce_gui_basics/Release/juce_gui_basics.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/juce_gui_basics'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make: *** [Makefile:157: /build/source/build/modules/Release/juce_gui_basics.a] Error 2
carla> make[1]: *** [Makefile:89: ../../../build/juce_graphics/Release/juce_graphics.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/juce_graphics'
carla> make[1]: *** [Makefile:86: ../../../build/juce_events/Release/juce_events.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/juce_events'
carla> g++: error: unrecognized command line option '-msse'
carla> make: *** [Makefile:157: /build/source/build/modules/Release/juce_graphics.a] Error 2
carla> g++: error: unrecognized command line option '-msse2'
carla> make: *** [Makefile:157: /build/source/build/modules/Release/juce_events.a] Error 2
carla> Compiling CarlaEngineDummy.cpp
carla> g++: error: unrecognized command line option '-msse'
carla> Compiling CarlaPluginLV2.cpp
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:44: ../../../build/rtmidi/Release/RtMidi.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/rtmidi'
carla> make: *** [Makefile:157: /build/source/build/modules/Release/rtmidi.a] Error 2
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-msse2'
carla> make[1]: *** [Makefile:81: ../../../build/backend/Release/CarlaPlugin.cpp.o] Error 1
carla> make[1]: *** Waiting for unfinished jobs....
carla> make[1]: *** [Makefile:109: ../../../build/backend/Release/CarlaEngine.cpp.o] Error 1
carla> Compiling src/ImageWidgets.cpp
carla> make[1]: *** Waiting for unfinished jobs....
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> Compiling CarlaEngineGraph.cpp
carla> Compiling CarlaPluginVST2.cpp
carla> make[1]: *** [Makefile:80: ../../../build/backend/Release/CarlaPluginInternal.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:48: ../../../build/rtaudio/Release/RtAudio.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/rtaudio'
carla> make: *** [Makefile:157: /build/source/build/modules/Release/rtaudio.a] Error 2
carla> make[1]: *** [Makefile:80: ../../build/interposer/Release/interposer-safe.cpp.o] Error 1
carla> make[1]: *** Waiting for unfinished jobs....
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:90: ../../build/interposer/Release/interposer-jack-x11.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:79: ../../../build/dgl/Release/Application.cpp.o] Error 1
carla> make[1]: *** Waiting for unfinished jobs....
carla> make[1]: *** [Makefile:81: ../../../build/backend/Release/CarlaPluginNative.cpp.o] Error 1
carla> Compiling src/NanoVG.cpp
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:85: ../../build/interposer/Release/interposer-x11.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/interposer'
carla> make: *** [Makefile:180: interposer] Error 2
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:79: ../../../build/dgl/Release/Color.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:110: ../../../build/backend/Release/CarlaEngineClient.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:81: ../../../build/backend/Release/CarlaPluginBridge.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-msse2'
carla> make[1]: *** [Makefile:79: ../../../build/dgl/Release/Geometry.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:81: ../../../build/backend/Release/CarlaPluginLADSPADSSI.cpp.o] Error 1
carla> make[1]: *** [Makefile:110: ../../../build/backend/Release/CarlaEngineData.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:81: ../../../build/backend/Release/CarlaPluginLV2.cpp.o] Error 1
carla> make[1]: *** [Makefile:79: ../../../build/dgl/Release/Image.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:110: ../../../build/backend/Release/CarlaEngineDummy.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:110: ../../../build/backend/Release/CarlaEngineGraph.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/backend/engine'
carla> make[1]: *** [Makefile:81: ../../../build/backend/Release/CarlaPluginVST2.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/backend/plugin'
carla> make: *** [Makefile:92: /build/source/build/modules/Release/carla_engine.a] Error 2
carla> make: *** [Makefile:98: /build/source/build/modules/Release/carla_plugin.a] Error 2
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> make[1]: *** [Makefile:79: ../../../build/dgl/Release/ImageWidgets.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:79: ../../../build/dgl/Release/NanoVG.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/modules/dgl'
carla> make: *** [Makefile:157: /build/source/build/modules/Release/dgl.a] Error 2
carla> Generating moc_CarlaStyle.qt5.cpp
carla> Generating moc_CarlaStyleAnimations.qt5.cpp
carla> Generating moc_CarlaStylePlugin.qt5.cpp
carla> Generating moc_CarlaStylePrivate.qt5.cpp
carla> Generating resources.qt5.cpp
carla> Compiling CarlaStyle.cpp (Qt5)
carla> Compiling moc_CarlaStyle.cpp (Qt5)
carla> Compiling moc_CarlaStyleAnimations.cpp (Qt5)
carla> Compiling moc_CarlaStylePrivate.cpp (Qt5)
carla> Compiling resources.cpp (Qt5)
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:196: ../../build/theme/Release/CarlaStyle.cpp.qt5.o] Error 1
carla> make[1]: *** Waiting for unfinished jobs....
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:186: ../../build/theme/Release/moc_CarlaStyle.qt5.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-msse2'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> g++: error: unrecognized command line option '-msse'
carla> g++: error: unrecognized command line option '-msse2'
carla> make[1]: *** [Makefile:186: ../../build/theme/Release/moc_CarlaStyleAnimations.qt5.cpp.o] Error 1
carla> make[1]: *** [Makefile:186: ../../build/theme/Release/moc_CarlaStylePrivate.qt5.cpp.o] Error 1
carla> g++: error: unrecognized command line option '-mfpmath=sse'
carla> make[1]: *** [Makefile:186: ../../build/theme/Release/resources.qt5.cpp.o] Error 1
carla> make[1]: Leaving directory '/build/source/source/theme'
carla> make: *** [Makefile:113: /build/source/build/modules/Release/theme.qt5.a] Error 2
error: --- Error --- nix-daemon
builder for '/nix/store/z7vbidg33zmb8m54112faqizdck4wnh3-carla-2.2.0.drv' failed with exit code 2; last 10 log lines:
  g++: error: unrecognized command line option '-mfpmath=sse'
  g++: error: unrecognized command line option '-mfpmath=sse'
  g++: error: unrecognized command line option '-msse'
  g++: error: unrecognized command line option '-msse2'
  make[1]: *** [Makefile:186: ../../build/theme/Release/moc_CarlaStyleAnimations.qt5.cpp.o] Error 1
  make[1]: *** [Makefile:186: ../../build/theme/Release/moc_CarlaStylePrivate.qt5.cpp.o] Error 1
  g++: error: unrecognized command line option '-mfpmath=sse'
  make[1]: *** [Makefile:186: ../../build/theme/Release/resources.qt5.cpp.o] Error 1
  make[1]: Leaving directory '/build/source/source/theme'
  make: *** [Makefile:113: /build/source/build/modules/Release/theme.qt5.a] Error 2

```

**Notify maintainers**
cc: @minijackson

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108273
