From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotdl: 3.5.1 -> 3.5.2
Date: Fri, 23 Apr 2021 18:50:32 +0000
Message-ID: <120443.patch.9ef9098a6a77@nixpkgs.nixlore.dev>
In-Reply-To: <120443@nixpkgs.nixlore.dev>
References: <120443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120443/commits/9ef9098a6a7736a58c02f53c53620d14055a54bd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/spotDL/spotify-downloader/releases/tag/v3.5.2
---
 pkgs/tools/audio/spotdl/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/audio/spotdl/default.nix b/pkgs/tools/audio/spotdl/default.nix
index 5dc6e39f8d2e..80480c91ca9a 100644
--- a/pkgs/tools/audio/spotdl/default.nix
+++ b/pkgs/tools/audio/spotdl/default.nix
@@ -1,30 +1,20 @@
 { lib
 , python3
 , fetchFromGitHub
-, fetchpatch
 , ffmpeg
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "spotdl";
-  version = "3.5.1";
+  version = "3.5.2";
 
   src = fetchFromGitHub {
     owner = "spotDL";
     repo = "spotify-downloader";
     rev = "v${version}";
-    sha256 = "sha256-Mc0aODyt0rwmBhkvY/gH1ODz4k8LOxyU5xXglSb6sPs=";
+    sha256 = "sha256-V9jIA+ULjZRj+uVy4Yh55PapPiqFy9I9ZVln1nt/bJw=";
   };
 
-  patches = [
-    # https://github.com/spotDL/spotify-downloader/pull/1254
-    (fetchpatch {
-      name = "subprocess-dont-use-shell.patch";
-      url = "https://github.com/spotDL/spotify-downloader/commit/fe9848518900577776b463ef0798796201e226ac.patch";
-      sha256 = "1kqq3y31dcx1zglywr564hkd2px3qx6sk3rkg7yz8n5hnfjhp6fn";
-    })
-  ];
-
   propagatedBuildInputs = with python3.pkgs; [
     spotipy
     pytube
