From: "Andrew Bruce" <me@andrewbruce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] microdude: use fetchFromGitHub and installPhase
Date: Wed, 01 Mar 2023 15:08:25 +0000
Message-ID: <219003.patch.275fbb48a7b6@nixpkgs.nixlore.dev>
In-Reply-To: <219003@nixpkgs.nixlore.dev>
References: <219003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219003/commits/275fbb48a7b63464f57a7b2dff2526469858083c
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/microdude/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/microdude/default.nix b/pkgs/applications/audio/microdude/default.nix
index 58dcda96ada2..a60b977fd985 100644
--- a/pkgs/applications/audio/microdude/default.nix
+++ b/pkgs/applications/audio/microdude/default.nix
@@ -1,5 +1,5 @@
 { lib
-, fetchgit
+, fetchFromGitHub
 , gnumake
 , gtk3
 , setproctitle
@@ -11,8 +11,9 @@ python3Packages.buildPythonApplication rec {
   pname = "microdude";
   version = "2.3";
 
-  src = fetchgit {
-    url = "https://github.com/dagargo/microdude";
+  src = fetchFromGitHub {
+    owner = "dagargo";
+    repo = "microdude";
     rev = "2.3";
     sha256 = "sha256-t3P6JMu//agRcLNtvcXki70kqlc4ed0P/oLYIL/2DcE=";
   };
@@ -32,7 +33,7 @@ python3Packages.buildPythonApplication rec {
     setuptools
   ];
 
-  postInstall = ''
+  installPhase = ''
     substituteInPlace Makefile \
       --replace "python3 setup.py install" "" \
       --replace gtk-update-icon-cache "gtk-update-icon-cache --ignore-theme-index" \
