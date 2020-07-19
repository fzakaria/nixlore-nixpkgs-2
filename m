From: "dawidsowa" <dawid_sowa@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] !fixup play-with-mpv: init at 2020-05-18
Date: Sun, 19 Jul 2020 12:59:20 +0000
Message-ID: <93473.patch.ae81d2072dc8@nixpkgs.nixlore.dev>
In-Reply-To: <93473@nixpkgs.nixlore.dev>
References: <93473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93473/commits/ae81d2072dc83929ac506dd6e9cbecc97cb579ba
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions from code review

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/video/play-with-mpv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/video/play-with-mpv/default.nix b/pkgs/tools/video/play-with-mpv/default.nix
index 118bc040b7eb..8a1fe446ebe2 100644
--- a/pkgs/tools/video/play-with-mpv/default.nix
+++ b/pkgs/tools/video/play-with-mpv/default.nix
@@ -2,7 +2,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "play-with-mpv";
-  version = "2020-05-18";
+  version = "unstable-2020-05-18";
 
   src = fetchFromGitHub {
       owner = "thann";
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
   nativeBuildInputs = [ git ];
   propagatedBuildInputs = [ youtube-dl ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace setup.py --replace \
     '"https://github.com/thann/install_freedesktop/tarball/master#egg=install_freedesktop-0.2.0"' \
     '"file://${install_freedesktop}#egg=install_freedesktop-0.2.0"'
