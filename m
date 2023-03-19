From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dir2opus: delete
Date: Sun, 19 Mar 2023 22:21:41 +0000
Message-ID: <222098.patch.8f8052b3e351@nixpkgs.nixlore.dev>
In-Reply-To: <222098@nixpkgs.nixlore.dev>
References: <222098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222098/commits/8f8052b3e35179a64b5bfe1046f0be55534420e3
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not exist.
---
 pkgs/tools/audio/dir2opus/default.nix | 36 ---------------------------
 pkgs/top-level/all-packages.nix       |  4 ---
 2 files changed, 40 deletions(-)
 delete mode 100644 pkgs/tools/audio/dir2opus/default.nix

diff --git a/pkgs/tools/audio/dir2opus/default.nix b/pkgs/tools/audio/dir2opus/default.nix
deleted file mode 100644
index c9729fa43d87..000000000000
--- a/pkgs/tools/audio/dir2opus/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, python, mutagen, wrapPython, opusTools, mpg123 }:
-
-let version = "0.12.2"; in
-stdenv.mkDerivation rec {
-  pname = "dir2opus";
-  inherit version;
-
-  pythonPath = [ mutagen ];
-  buildInputs = [ wrapPython ];
-  propagatedBuildInputs = [ opusTools mpg123 ];
-
-  src = fetchFromGitHub {
-    owner = "ehmry";
-    repo = "dir2opus";
-    rev = version;
-    hash = "sha256-ZEsXwqxikWxFOz99wTI3rEK/rEYA+BSWGrCwW4q+FFc=";
-  };
-
-  postPatch = "sed -i -e 's|#!/usr/bin/python|#!${python}/bin/python|' dir2opus";
-
-  installPhase =
-    ''
-      mkdir -p $out/bin $out/share/man/man1
-      cp dir2opus $out/bin
-      cp dir2opus.1 $out/share/man/man1
-    '';
-
-  postFixup = "wrapPythonPrograms";
-
-  meta = with lib; {
-    homepage = "https://github.com/ehmry/dir2opus";
-    maintainers = [ maintainers.ehmry ];
-    license = licenses.gpl2;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 661e8562143b..ddf7fe6b419e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6678,10 +6678,6 @@ with pkgs;
 
   diffutils = callPackage ../tools/text/diffutils { };
 
-  dir2opus = callPackage ../tools/audio/dir2opus {
-    inherit (python2Packages) mutagen python wrapPython;
-  };
-
   dsp = callPackage ../tools/audio/dsp { };
 
   dirdiff = callPackage ../tools/text/dirdiff {
