From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notary: 0.6.1 -> 0.7.0
Date: Sat, 14 May 2022 13:35:15 +0000
Message-ID: <173027.patch.87369473fa4d@nixpkgs.nixlore.dev>
In-Reply-To: <173027@nixpkgs.nixlore.dev>
References: <173027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173027/commits/87369473fa4d6470de660c16625313dee1c38d5b
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/notary/default.nix        | 41 +++++++------------
 pkgs/tools/security/notary/no-git-usage.patch | 15 -------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 18 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/tools/security/notary/no-git-usage.patch

diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
index ab6ec0b16818..6752d7a13020 100644
--- a/pkgs/tools/security/notary/default.nix
+++ b/pkgs/tools/security/notary/default.nix
@@ -1,39 +1,29 @@
-{ lib, fetchFromGitHub, buildGoPackage, libtool }:
+{ lib, fetchFromGitHub, buildGoModule, pkcs11Support ? true }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "notary";
-  version = "0.6.1";
-  gitcommit = "d6e1431f";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
-    owner = "theupdateframework";
+    owner = "notaryproject";
     repo = "notary";
     rev = "v${version}";
-    sha256 = "1ak9dk6vjny5069hp3w36dbjawcnaq82l3i2qvf7mn7zfglbsnf9";
+    sha256 = "sha256-jTf9CwyUgDWY2lmi+6HWOOc4rNWfNke0CfL3VEbHRVY=";
   };
 
-  patches = [ ./no-git-usage.patch ];
+  vendorSha256 = null;
 
-  buildInputs = [ libtool ];
-  buildPhase = ''
-    runHook preBuild
-    cd go/src/github.com/theupdateframework/notary
-    SKIPENVCHECK=1 make client GITCOMMIT=${gitcommit}
-    runHook postBuild
-  '';
+  excludedPackages = [ "cmd/escrow" ];
 
-  goPackagePath = "github.com/theupdateframework/notary";
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/theupdateframework/notary/version.NotaryVersion=${version}"
+  ];
 
-  installPhase = ''
-    runHook preInstall
-    install -D bin/notary $out/bin/notary
-    runHook postInstall
-  '';
+  tags = [ ] ++ lib.optionals pkcs11Support [ "pkcs11key" ];
 
-  #doCheck = true; # broken by tzdata: 2018g -> 2019a
-  checkPhase = ''
-    make test PKGS=github.com/theupdateframework/notary/cmd/notary
-  '';
+  checkFlags = [ "-short" ];
 
   meta = with lib; {
     description = "A project that allows anyone to have trust over arbitrary collections of data";
@@ -58,8 +48,7 @@ buildGoPackage rec {
       integrity of the received content.
     '';
     license = licenses.asl20;
-    homepage = "https://github.com/theupdateframework/notary";
+    homepage = "https://github.com/notaryproject/notary";
     maintainers = with maintainers; [ vdemeester ];
-    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/tools/security/notary/no-git-usage.patch b/pkgs/tools/security/notary/no-git-usage.patch
deleted file mode 100644
index 363eefe36921..000000000000
--- a/pkgs/tools/security/notary/no-git-usage.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/Makefile b/Makefile
-index ab794165..0cbd047f 100644
---- a/Makefile
-+++ b/Makefile
-@@ -5,8 +5,8 @@ PREFIX?=$(shell pwd)
- # Add to compile time flags
- NOTARY_PKG := github.com/theupdateframework/notary
- NOTARY_VERSION := $(shell cat NOTARY_VERSION)
--GITCOMMIT := $(shell git rev-parse --short HEAD)
--GITUNTRACKEDCHANGES := $(shell git status --porcelain --untracked-files=no)
-+GITCOMMIT ?= $(shell git rev-parse --short HEAD)
-+GITUNTRACKEDCHANGES :=
- ifneq ($(GITUNTRACKEDCHANGES),)
- GITCOMMIT := $(GITCOMMIT)-dirty
- endif
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a86ab8e64ed7..7bc14283e6e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8781,7 +8781,9 @@ with pkgs;
 
   noisetorch = callPackage ../applications/audio/noisetorch { };
 
-  notary = callPackage ../tools/security/notary { };
+  notary = callPackage ../tools/security/notary {
+    buildGoModule = buildGo116Module;
+  };
 
   notify-osd = callPackage ../applications/misc/notify-osd { };
 
