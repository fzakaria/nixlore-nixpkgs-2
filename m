From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] pulseaudio-dlna: ensure pactl is available
Date: Sat, 15 Jan 2022 09:07:17 +0000
Message-ID: <155086.patch.10491080407f@nixpkgs.nixlore.dev>
In-Reply-To: <155086@nixpkgs.nixlore.dev>
References: <155086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155086/commits/10491080407f94024bda1922406047276c40d278
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pulseaudio-dlna shells out to pactl to configure sinks and sources.
As pactl might not be in $PATH, add --suffix it (so pactl configured by the
user get priority)

(cherry picked from commit f567ff4440b5cfe085348620c2784d71cc5c7792)
---
 pkgs/applications/audio/pulseaudio-dlna/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/audio/pulseaudio-dlna/default.nix b/pkgs/applications/audio/pulseaudio-dlna/default.nix
index 98803b32ec9f..384718f1db54 100644
--- a/pkgs/applications/audio/pulseaudio-dlna/default.nix
+++ b/pkgs/applications/audio/pulseaudio-dlna/default.nix
@@ -13,6 +13,7 @@
 , sox
 , vorbisSupport ? true
 , vorbis-tools
+, pulseaudio
 }:
 
 python3Packages.buildPythonApplication {
@@ -54,6 +55,11 @@ python3Packages.buildPythonApplication {
   ++ lib.optional soxSupport sox
   ++ lib.optional vorbisSupport vorbis-tools;
 
+  # pulseaudio-dlna shells out to pactl to configure sinks and sources.
+  # As pactl might not be in $PATH, add --suffix it (so pactl configured by the
+  # user get priority)
+  makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ pulseaudio ]}" ];
+
   # upstream has no tests
   checkPhase = ''
     $out/bin/pulseaudio-dlna --help > /dev/null
