From: "fomichevmi" <59839128+fomichevmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pigz: use github as a source
Date: Wed, 20 Apr 2022 17:39:31 +0000
Message-ID: <169462.patch.6a9aafbf3bc0@nixpkgs.nixlore.dev>
In-Reply-To: <169462@nixpkgs.nixlore.dev>
References: <169462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169462/commits/6a9aafbf3bc051b2fdbd91c35f2153ba9dc27398
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current url which is provided for pigz is not accessible any longer.
Use github as a source instead
---
 pkgs/tools/compression/pigz/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/compression/pigz/default.nix b/pkgs/tools/compression/pigz/default.nix
index 6dbe190c400b..e7a1df5fd6cd 100644
--- a/pkgs/tools/compression/pigz/default.nix
+++ b/pkgs/tools/compression/pigz/default.nix
@@ -1,12 +1,14 @@
-{ lib, stdenv, fetchurl, zlib, util-linux }:
+{ lib, stdenv, fetchFromGitHub, zlib, util-linux }:
 
 stdenv.mkDerivation rec {
   pname = "pigz";
   version = "2.6";
 
-  src = fetchurl {
-    url = "https://www.zlib.net/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-Lu17DXRJ0dcJA/KmLNYAXSYus6jJ6YaHvIy7WAnbKn0=";
+  src = fetchFromGitHub {
+      owner = "madler";
+      repo = "${pname}";
+      rev = "refs/tags/v${version}";
+      sha256 = "146qkmzi199xwmmf6bllanqfyl702fm1rnad8cd5r5yyrp5ks115";
   };
 
   enableParallelBuilding = true;
