From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scallion: drop
Date: Wed, 16 Feb 2022 00:03:11 +0000
Message-ID: <160238.patch.e4d3cc8f6705@nixpkgs.nixlore.dev>
In-Reply-To: <160238@nixpkgs.nixlore.dev>
References: <160238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160238/commits/e4d3cc8f6705211ef4dc1f549473975fa59c7bc3
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/scallion/default.nix | 36 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/tools/security/scallion/default.nix

diff --git a/pkgs/tools/security/scallion/default.nix b/pkgs/tools/security/scallion/default.nix
deleted file mode 100644
index 6f0dcd1bb013..000000000000
--- a/pkgs/tools/security/scallion/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, mono, openssl_1_0_2, ocl-icd }:
-
-stdenv.mkDerivation rec {
-  version = "2.1";
-  pname = "scallion";
-
-  src = fetchFromGitHub {
-    owner = "lachesis";
-    repo = "scallion";
-    rev = "v${version}";
-    sha256 = "1l9aj101xpsaaa6kmmhmq68m6z8gzli1iaaf8xaxbivq0i7vka9k";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ mono ];
-
-  buildPhase = ''
-    xbuild scallion.sln
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share
-    cp scallion/bin/Debug/* $out/share/
-    makeWrapper ${mono}/bin/mono $out/bin/scallion \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ openssl_1_0_2 ocl-icd ]} \
-      --add-flags $out/share/scallion.exe
-  '';
-
-  meta = with lib; {
-    description = "GPU-based tor hidden service name generator";
-    homepage = src.meta.homepage;
-    license = licenses.mit;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ volth ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index afce83f9c5e0..35cf5675cd6e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1057,6 +1057,7 @@ mapAliases ({
   saneBackendsGit = sane-backends; # Added 2016-01-02
   saneFrontends = sane-frontends; # Added 2016-01-02
   scaff = throw "scaff is deprecated - replaced by https://gitlab.com/jD91mZM2/inc (not in nixpkgs yet)"; # Added 2020-03-01
+  scallion = throw "scallion has been removed, because it is currently unmaintained upstream"; # added 2021-12-15
   scim = sc-im; # Added 2016-01-22
   scollector = bosun; # Added 2018-04-25
   scyther = throw "scyther has been removed since it currently only supports Python 2, see https://github.com/cascremers/scyther/issues/20"; # Added 2021-10-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e6ff11c352a..d7b5d00897d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9564,8 +9564,6 @@ with pkgs;
 
   sasview = libsForQt5.callPackage ../applications/science/misc/sasview {};
 
-  scallion = callPackage ../tools/security/scallion { };
-
   scanbd = callPackage ../tools/graphics/scanbd { };
 
   scdoc = callPackage ../tools/typesetting/scdoc { };
