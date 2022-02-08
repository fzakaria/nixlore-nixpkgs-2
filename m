From: "Connor Baker" <connorbaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] hadoop: Don't case-split on supported architectures
Date: Tue, 08 Feb 2022 13:27:10 +0000
Message-ID: <158613.patch.2bb25dbe7ce9@nixpkgs.nixlore.dev>
In-Reply-To: <158613@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613/commits/2bb25dbe7ce9f2bb09cfc3811acb1c30cc3e6bbd
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/hadoop/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
index 6444d75829de..6990feaf7261 100644
--- a/pkgs/applications/networking/cluster/hadoop/default.nix
+++ b/pkgs/applications/networking/cluster/hadoop/default.nix
@@ -22,13 +22,7 @@ with lib;
 let
   common = { pname, version, untarDir ? "${pname}-${version}", sha256, jdk, openssl, nativeLibs ? [ ], libPatches ? "" }:
     let
-      platformUrlSuffix =
-        if stdenv.isx86_64 && (stdenv.isLinux || stdenv.isDarwin)
-        then ""
-        else
-          if stdenv.isAarch64 && (stdenv.isLinux || stdenv.isDarwin)
-          then "-aarch64"
-          else throw "Hadoop does not currently support ${stdenv.system}.";
+      platformUrlSuffix = optionalString stdenv.isAarch64 "-aarch64";
     in
     stdenv.mkDerivation rec {
       inherit pname version jdk libPatches untarDir openssl;
