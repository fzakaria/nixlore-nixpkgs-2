From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dmidecode fix pname and download URL
Date: Thu, 17 Sep 2020 18:38:21 +0000
Message-ID: <98175.patch.c31abe34464b@nixpkgs.nixlore.dev>
In-Reply-To: <98175@nixpkgs.nixlore.dev>
References: <98175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98175/commits/c31abe34464b8b979eb98b552b92ce31e14cacef
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dmidecode/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/dmidecode/default.nix b/pkgs/os-specific/linux/dmidecode/default.nix
index 46765bde74e3..ef8af82d63bc 100644
--- a/pkgs/os-specific/linux/dmidecode/default.nix
+++ b/pkgs/os-specific/linux/dmidecode/default.nix
@@ -1,10 +1,11 @@
 { stdenv, fetchurl, fetchpatch }:
 
 stdenv.mkDerivation rec {
-  name = "dmidecode-3.2.8";
-
+  pname = "dmidecode";
+  version = "3.2.8";
   src = fetchurl {
-    url = "mirror://savannah/dmidecode/${name}.tar.xz";
+    # Download version in upstream is 3.2. Version 3.2.8 does not come from upstream and was made up to differentiate the applied recommended patches bellow.
+    url = "mirror://savannah/dmidecode/${pname}-3.2.tar.xz";
     sha256 = "1pcfhcgs2ifdjwp7amnsr3lq95pgxpr150bjhdinvl505px0cw07";
   };
 
