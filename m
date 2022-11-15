From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mindustry:_126.2_=E2=86=92_140.4?=
Date: Tue, 15 Nov 2022 03:30:42 +0000
Message-ID: <200743.c1314713646@nixpkgs.nixlore.dev>
In-Reply-To: <200743@nixpkgs.nixlore.dev>
References: <200743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200743#issuecomment-1314713646
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build this and test it successfully on an online server! Unfortunately the audio didnt work.

Debugging with:
```diff
diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
index 51d8577caa7..5bad0196007 100644
--- a/pkgs/games/mindustry/default.nix
+++ b/pkgs/games/mindustry/default.nix
@@ -159,6 +161,7 @@ stdenv.mkDerivation rec {
     sed -ie "/curl.*glew/{;s#curl -o #cp ${glewSource} #;s# -L http.*\.zip##;}" Arc/backends/backend-sdl/build.gradle
     sed -ie "/curl.*sdlmingw/{;s#curl -o #cp ${SDLmingwSource} #;s# -L http.*\.tar.gz##;}" Arc/backends/backend-sdl/build.gradle

+    sed -ie "s#-DWITH_MINIAUDIO#-DWITH_MINIAUDIO -DMA_DEBUG_OUTPUT#g" Arc/arc-core/build.gradle

     pushd Mindustry
   '' + optionalString enableClient ''

[xxx@xxx:~/projects/nixpkgs]$
```
We get the following output:
```
[I] [Core] Initialized SDL v2.24.0
DEBUG: Failed to initialize WASAPI backend.
DEBUG: Failed to initialize DirectSound backend.
DEBUG: Failed to initialize WinMM backend.
DEBUG: Failed to initialize Core Audio backend.
DEBUG: Failed to initialize sndio backend.
DEBUG: Failed to initialize audio(4) backend.
DEBUG: Failed to initialize OSS backend.
DEBUG: Attempting to initialize PulseAudio backend...
DEBUG: Loading library: libpulse.so
INFO: Failed to load library: libpulse.so
DEBUG: Loading library: libpulse.so.0
INFO: Failed to load library: libpulse.so.0
DEBUG: Failed to initialize PulseAudio backend.
DEBUG: Attempting to initialize ALSA backend...
DEBUG: Loading library: libasound.so.2
INFO: Failed to load library: libasound.so.2
DEBUG: Loading library: libasound.so
INFO: Failed to load library: libasound.so
DEBUG: [ALSA] Failed to open shared object.
DEBUG: Failed to initialize ALSA backend.
DEBUG: Attempting to initialize JACK backend...
DEBUG: Loading library: libjack.so
INFO: Failed to load library: libjack.so
DEBUG: Loading library: libjack.so.0
INFO: Failed to load library: libjack.so.0
DEBUG: Failed to initialize JACK backend.
DEBUG: Failed to initialize AAudio backend.
DEBUG: Failed to initialize OpenSL|ES backend.
DEBUG: Failed to initialize Web Audio backend.
DEBUG: Failed to initialize Custom backend.
DEBUG: Failed to initialize Null backend.
[E] Failed to initialize audio, disabling sound: arc.util.ArcRuntimeException: Other error
	at arc.audio.Soloud.init(Native Method)
	at arc.audio.Audio.initialize(Audio.java:41)
	at arc.audio.Audio.<init>(Audio.java:30)
	at arc.backend.sdl.SdlApplication.<init>(SdlApplication.java:42)
	at mindustry.desktop.DesktopLauncher.main(DesktopLauncher.java:39)
```
Which suggests it cannot find the right libraries.
