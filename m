From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mindustry:_126.2_=E2=86=92_140.4?=
Date: Tue, 15 Nov 2022 19:46:07 +0000
Message-ID: <200743.c1315787070@nixpkgs.nixlore.dev>
In-Reply-To: <200743@nixpkgs.nixlore.dev>
References: <200743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200743#issuecomment-1315787070
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing the exact same issue:
```
[I] [Core] Initialized SDL v2.24.2
[E] Failed to initialize audio, disabling sound: arc.util.ArcRuntimeException: Other error
        at arc.audio.Soloud.init(Native Method)
        at arc.audio.Audio.initialize(Audio.java:41)
        at arc.audio.Audio.<init>(Audio.java:30)
        at arc.backend.sdl.SdlApplication.<init>(SdlApplication.java:42)
        at mindustry.desktop.DesktopLauncher.main(DesktopLauncher.java:39)

[I] [GL] Version: OpenGL 4.6.0 / Intel / Mesa Intel(R) HD Graphics 530 (SKL GT2)
[I] [GL] Max texture size: 16384
[I] [GL] Using OpenGL 2 context.
[I] [JAVA] Version: 17.0.4
[I] [RAM] Available: 7.8 GB
[I] [Mindustry] Version: 140.3
[I] Total time to load: 3373ms
[I] Fetching community servers at https://raw.githubusercontent.com/Anuken/Mindustry/master/servers_v7.json
[I] Fetched 26 community servers.
```
I'll see if adding pulseaudio works for me. I am using pulseaudio at least.

Edit: after applying the following patch, it still didn't work for me. The cmdline output of mindustry changed though.
```
diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
index 51d8577caa7..c347aaa4cb2 100644
--- a/pkgs/games/mindustry/default.nix
+++ b/pkgs/games/mindustry/default.nix
@@ -16,6 +16,8 @@
 , alsa-plugins
 , glew
 
+, libpulseaudio
+
 # Make the build version easily overridable.
 # Server and client build versions must match, and an empty build version means
 # any build is allowed, so this parameter acts as a simple whitelist.
@@ -188,7 +190,8 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     makeWrapper ${jdk}/bin/java $out/bin/mindustry \
       --add-flags "-jar $out/share/mindustry.jar" \
-      --set ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib/
+      --set ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib/ \
+      --prefix LD_LIBRARY_PATH : ${libpulseaudio}/lib
 
     # Retain runtime depends to prevent them from being cleaned up.
     # Since a jar is a compressed archive, nix can't figure out that the dependency is actually in there,
```
New output:
```
[I] [Core] Initialized SDL v2.24.0
[I] [Audio] Initialized SoLoud 202111 using MiniAudio at 44100hz / 900 samples / 2 channels
[I] [GL] Version: OpenGL 4.6.0 / Intel / Mesa Intel(R) HD Graphics 530 (SKL GT2)
[I] [GL] Max texture size: 16384
[I] [GL] Using OpenGL 2 context.
[I] [JAVA] Version: 17.0.4
[I] [RAM] Available: 7.8 GB
[I] [Mindustry] Version: 140.3
[I] Total time to load: 13814ms
[I] Fetching community servers at https://raw.githubusercontent.com/Anuken/Mindustry/master/servers_v7.json
[I] Fetched 26 community servers.
```
