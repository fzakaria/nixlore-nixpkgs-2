From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.jellyfish: link to libiconv on darwin
Date: Sun, 27 Aug 2023 05:56:41 +0000
Message-ID: <251717.patch.5d6f8daf25ac@nixpkgs.nixlore.dev>
In-Reply-To: <251717@nixpkgs.nixlore.dev>
References: <251717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251717/commits/5d6f8daf25ac860de2d14308ab001b5a7bb52dda
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jellyfish/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/jellyfish/default.nix b/pkgs/development/python-modules/jellyfish/default.nix
index 26f34fd5f13aa..5afe54567cb4e 100644
--- a/pkgs/development/python-modules/jellyfish/default.nix
+++ b/pkgs/development/python-modules/jellyfish/default.nix
@@ -1,10 +1,12 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
 , isPy3k
 , pytest
 , unicodecsv
 , rustPlatform
+, libiconv
 }:
 
 buildPythonPackage rec {
@@ -25,6 +27,10 @@ buildPythonPackage rec {
     cargoSetupHook
   ];
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    libiconv
+  ];
+
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}-rust-dependencies";
