From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiobookshelf: delete unused wrapper
Date: Fri, 14 Apr 2023 13:42:09 +0000
Message-ID: <226154.patch.594486cf0778@nixpkgs.nixlore.dev>
In-Reply-To: <226154@nixpkgs.nixlore.dev>
References: <226154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226154/commits/594486cf0778d4a69f5c4bd43a26dfae50dfe3eb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/audiobookshelf/default.nix |  7 +--
 pkgs/servers/audiobookshelf/wrapper.nix | 61 -------------------------
 2 files changed, 1 insertion(+), 67 deletions(-)
 delete mode 100644 pkgs/servers/audiobookshelf/wrapper.nix

diff --git a/pkgs/servers/audiobookshelf/default.nix b/pkgs/servers/audiobookshelf/default.nix
index dbb067b1922f..f2fa97d97684 100644
--- a/pkgs/servers/audiobookshelf/default.nix
+++ b/pkgs/servers/audiobookshelf/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, pkgs, fetchFromGitHub, runCommand, buildNpmPackage, nodejs-16_x, tone, ffmpeg-full, util-linux, libwebp }:
+{ lib, stdenv, pkgs, fetchFromGitHub, runCommand, buildNpmPackage, nodejs-16_x, tone, ffmpeg-full, util-linux }:
 
 let
   nodejs = nodejs-16_x;
@@ -26,11 +26,6 @@ let
     npmBuildScript = "generate";
     npmDepsHash = "sha256-Hsa7ZauUTtYQcCxw1cpuxQ/RfdRvBIh3PO1DXDUbELk=";
   };
-
-  wrapper = import ./wrapper.nix {
-    inherit stdenv ffmpeg-full tone pname nodejs;
-  };
-
 in buildNpmPackage {
   inherit pname version src;
 
diff --git a/pkgs/servers/audiobookshelf/wrapper.nix b/pkgs/servers/audiobookshelf/wrapper.nix
deleted file mode 100644
index cbe7e3ebd971..000000000000
--- a/pkgs/servers/audiobookshelf/wrapper.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ stdenv, ffmpeg-full, tone, pname, nodejs }: ''
-    #!${stdenv.shell}
-
-    port=8000
-    host=0.0.0.0
-    config=$(pwd)/config
-    metadata=$(pwd)/metadata
-
-    LONGOPTS=host:,port:,config:,metadata:,help
-    args=$(getopt -l "$LONGOPTS" -o h -- "$@")
-
-    eval set -- "$args"
-
-    while [ $# -ge 1 ]; do
-      case "$1" in
-        --)
-          # No more options left.
-          shift
-          break
-          ;;
-        --host)
-          host="$2"
-          shift
-          ;;
-        --port)
-          port="$2"
-          shift
-          ;;
-        --config)
-          if [[ "''${2:0:1}" = "/" ]]; then
-            config="$2"
-          else
-            config="$(pwd)/$2"
-          fi
-          shift
-          ;;
-        --metadata)
-          if [[ "''${2:0:1}" = "/" ]]; then
-            metadata="$2"
-          else
-            metadata="$(pwd)/$2"
-          fi
-          shift
-          ;;
-        --help|-h)
-          echo "Usage: audiobookshelf [--host <host>] [--port <port>] [--metadata <dir>] [--config <dir>]"
-          shift
-          ;;
-      esac
-      shift
-    done
-
-    NODE_ENV=production \
-      SOURCE=nixpkgs \
-      FFMPEG_PATH=${ffmpeg-full}/bin/ffmpeg \
-      FFPROBE_PATH=${ffmpeg-full}/bin/ffprobe \
-      TONE_PATH=${tone}/bin/tone \
-      CONFIG_PATH="$config" \
-      METADATA_PATH="$metadata" \
-      PORT="$port" \
-      HOST="$host" \''
