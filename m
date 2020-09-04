From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxslt: make generate-id deterministic
Date: Fri, 04 Sep 2020 16:36:13 +0000
Message-ID: <97135.patch.2a3d31b069d4@nixpkgs.nixlore.dev>
In-Reply-To: <97135@nixpkgs.nixlore.dev>
References: <97135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97135/commits/2a3d31b069d47adf2c198b02346a5708afd9fa13
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes NixOS manual builds reproducible.
---
 pkgs/development/libraries/libxslt/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
index cf91d7656bf0..b7c6f1660223 100644
--- a/pkgs/development/libraries/libxslt/default.nix
+++ b/pkgs/development/libraries/libxslt/default.nix
@@ -29,6 +29,14 @@ stdenv.mkDerivation rec {
   ] ++ stdenv.lib.optional pythonSupport "--with-python=${python}"
     ++ stdenv.lib.optional (!cryptoSupport) "--without-crypto";
 
+  patches = [
+    # Makes NixOS manual build deterministic
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/libx/libxslt/1.1.34-4/debian/patches/0002-Make-generate-id-deterministic.patch";
+      sha256 = "0i2m8vfpnx8d07vcqpflqbydixw6xara3ic7dyc5s829h4j0w7x0";
+    })
+  ];
+
   postFixup = ''
     moveToOutput bin/xslt-config "$dev"
     moveToOutput lib/xsltConf.sh "$dev"
