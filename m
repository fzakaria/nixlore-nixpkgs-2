From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/68] ocamlPackages.mirage-block-ramdisk: mark as broken
Date: Mon, 01 Aug 2022 01:26:31 +0000
Message-ID: <184394.patch.3e83bb04ff17@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/3e83bb04ff17c336180877ce780744dc859f7713
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-block-ramdisk/default.nix          | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
index 94e862a6bc9c..0a112e63aac8 100644
--- a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildDunePackage, io-page, mirage-block }:
+{ lib, fetchurl, buildDunePackage, io-page, mirage-block}:
 
 buildDunePackage rec {
   pname = "mirage-block-ramdisk";
@@ -21,5 +21,9 @@ buildDunePackage rec {
     homepage = "https://github.com/mirage/mirage-block-ramdisk";
     license = licenses.isc;
     maintainers = with maintainers; [ ehmry ];
+    # mirage-block-ramdisk uses an incompatable version of cstruct (<6.1.0) and
+    # is only dependen on by other broken packages. No update has been pushed
+    # since 2022-07-06, so might be abandoned?
+    broken = true;
   };
 }
