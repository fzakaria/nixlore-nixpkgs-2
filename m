From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] patchutils: add forStdenvBootstrap flag
Date: Sun, 28 Aug 2022 09:29:45 +0000
Message-ID: <188587.patch.afad2fc95770@nixpkgs.nixlore.dev>
In-Reply-To: <188587@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587/commits/afad2fc95770e0c7e19d8851cff49c92a7c9d6bd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/patchutils/generic.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
index d1cd4334e119..51628f0c8005 100644
--- a/pkgs/tools/text/patchutils/generic.nix
+++ b/pkgs/tools/text/patchutils/generic.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl, perl, makeWrapper
 , version, sha256, patches ? [], extraBuildInputs ? []
+, forStdenvBootstrap ? false
 , ...
 }:
 stdenv.mkDerivation rec {
@@ -11,14 +12,14 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = lib.optionals (!forStdenvBootstrap) [ makeWrapper ];
   buildInputs = [ perl ] ++ extraBuildInputs;
   hardeningDisable = [ "format" ];
 
   # tests fail when building in parallel
   enableParallelBuilding = false;
 
-  postInstall = ''
+  postInstall = lib.optionalString (!forStdenvBootstrap) ''
     for bin in $out/bin/{splitdiff,rediff,editdiff,dehtmldiff}; do
       wrapProgram "$bin" \
         --prefix PATH : "$out/bin"
