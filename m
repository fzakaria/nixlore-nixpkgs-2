From: "Alissa Ceres" <aqh+gh@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] frescobaldi: 3.1.3 -> 3.2
Date: Tue, 31 Jan 2023 13:28:09 +0000
Message-ID: <213772.patch.a3f3c259345f@nixpkgs.nixlore.dev>
In-Reply-To: <213772@nixpkgs.nixlore.dev>
References: <213772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213772/commits/a3f3c259345fd51f9d7b71849ccbb4cd25e32d94
X-GitHub-Login: esceral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/frescobaldi/frescobaldi/blob/v3.2/ChangeLog
---
 pkgs/misc/frescobaldi/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/frescobaldi/default.nix b/pkgs/misc/frescobaldi/default.nix
index 03a402225f1b..39fc9775157e 100644
--- a/pkgs/misc/frescobaldi/default.nix
+++ b/pkgs/misc/frescobaldi/default.nix
@@ -2,18 +2,19 @@
 
 buildPythonApplication rec {
   pname = "frescobaldi";
-  version = "3.1.3";
+  version = "3.2";
 
   src = fetchFromGitHub {
     owner = "wbsoft";
     repo = "frescobaldi";
     rev = "v${version}";
-    sha256 = "1p8f4vn2dpqndw1dylmg7wms6vi69zcfj544c908s4r8rrmbycyf";
+    sha256 = "sha256-q340ChF7VZcbLMW/nd1so7WScsPfbdeJUjTzsY5dkec=";
   };
 
   propagatedBuildInputs = with python3Packages; [
     lilypond pygame python-ly sip_4
     pyqt5 poppler-qt5
+    qpageview
     pyqtwebengine
   ];
 
@@ -49,7 +50,7 @@ buildPythonApplication rec {
       fonts and keyboard shortcuts
     '';
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ sepi ];
+    maintainers = with maintainers; [ sepi ceres ];
     platforms = platforms.all;
     broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/frescobaldi.x86_64-darwin
   };
