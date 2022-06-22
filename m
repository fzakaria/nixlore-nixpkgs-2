From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lesspipe: order mkDerivation attributes to be more standard
Date: Wed, 22 Jun 2022 14:40:52 +0000
Message-ID: <178581.patch.bd4ffe92d170@nixpkgs.nixlore.dev>
In-Reply-To: <178581@nixpkgs.nixlore.dev>
References: <178581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178581/commits/bd4ffe92d170724976737cd0043fed60f1eab315
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lesspipe/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
index de35546da419..0f2d4e4fe11c 100644
--- a/pkgs/tools/misc/lesspipe/default.nix
+++ b/pkgs/tools/misc/lesspipe/default.nix
@@ -4,15 +4,25 @@ stdenv.mkDerivation rec {
   pname = "lesspipe";
   version = "2.05";
 
+  src = fetchFromGitHub {
+    owner = "wofr06";
+    repo = "lesspipe";
+    rev = "v${version}";
+    sha256 = "sha256-mRgOndoDpyMnlj/BIoqwpZzuth4eA6yoB2VFZOigRw4=";
+  };
+
   nativeBuildInputs = [ perl makeWrapper ];
   buildInputs = [ perl bash ];
   strictDeps = true;
+
   postPatch = ''
     patchShebangs --build configure
     substituteInPlace configure --replace '/etc/bash_completion.d' '/share/bash-completion/completions'
   '';
+
   configureFlags = [ "--shell=${bash}/bin/bash" "--prefix=/" ];
   configurePlatforms = [ ];
+
   dontBuild = true;
 
   installFlags = [ "DESTDIR=$(out)" ];
@@ -23,13 +33,6 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  src = fetchFromGitHub {
-    owner = "wofr06";
-    repo = "lesspipe";
-    rev = "v${version}";
-    sha256 = "sha256-mRgOndoDpyMnlj/BIoqwpZzuth4eA6yoB2VFZOigRw4=";
-  };
-
   meta = with lib; {
     description = "A preprocessor for less";
     longDescription = ''
