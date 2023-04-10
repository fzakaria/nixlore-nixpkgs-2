From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: add setup-hook for unpacking .deb files
Date: Mon, 10 Apr 2023 17:55:53 +0000
Message-ID: <225504.c1502116938@nixpkgs.nixlore.dev>
In-Reply-To: <225504@nixpkgs.nixlore.dev>
References: <225504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225504#issuecomment-1502116938
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tested and diffoscope'd the output
```diff
diff --git a/pkgs/servers/jibri/default.nix b/pkgs/servers/jibri/default.nix
index 5bf50d01752..8f1a66b8527 100644
--- a/pkgs/servers/jibri/default.nix
+++ b/pkgs/servers/jibri/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, dpkg, jdk11_headless, makeWrapper, writeText, xorg }:
+{ lib, stdenv, fetchzip, dpkg, jdk11_headless, makeWrapper, writeText, xorg }:
 
 let
   xorgModulePaths = writeText "module-paths" ''
@@ -14,14 +14,14 @@ in
 stdenv.mkDerivation rec {
   pname = "jibri";
   version = "8.0-140-gccc7278";
-  src = fetchurl {
+  src = fetchzip {
     url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
-    sha256 = "TiKCK41ar3X1aOrGitnNBr/iWru1HOjjGkwLBB76M1M=";
+    sha256 = "sha256-L8wivKxb5OWfbnU/7Rs6GzecDLOCxAsukoO2Qj7egfU=";
+    nativeBuildInputs = [ dpkg ];
   };
 
   dontBuild = true;
-  nativeBuildInputs = [ dpkg makeWrapper ];
-  unpackCmd = "dpkg-deb -x $src debcontents";
+  nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
     runHook preInstall
```

and it works
