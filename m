From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncompress: split "name" in "pname" and "version"
Date: Thu, 18 Feb 2021 18:33:45 +0000
Message-ID: <113626.patch.2be7907cba73@nixpkgs.nixlore.dev>
In-Reply-To: <113626@nixpkgs.nixlore.dev>
References: <113626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113626/commits/2be7907cba73bdded8b78adf668e28ef28c8404d
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/ncompress/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/compression/ncompress/default.nix b/pkgs/tools/compression/ncompress/default.nix
index 617bb07dfab7..f580709495ed 100644
--- a/pkgs/tools/compression/ncompress/default.nix
+++ b/pkgs/tools/compression/ncompress/default.nix
@@ -1,12 +1,13 @@
 {lib, stdenv, fetchurl}:
 
 stdenv.mkDerivation rec {
-  name = "ncompress-5.0";
+  pname = "ncompress";
+  version = "5.0";
 
   builder = ./builder.sh;
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/ncompress/${name}.tar.gz";
+    url = "mirror://sourceforge/project/ncompress/${pname}-${version}.tar.gz";
     sha256 = "004r086c11sw9vg2j3srgxpz98w8pycjl33bk3pgqnd0s92igrn4";
   };
 
