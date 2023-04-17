From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trurl: add passthru.tests.version
Date: Mon, 17 Apr 2023 19:52:11 +0000
Message-ID: <226699.patch.215801b5f4f8@nixpkgs.nixlore.dev>
In-Reply-To: <226699@nixpkgs.nixlore.dev>
References: <226699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226699/commits/215801b5f4f857454c4f245410501aba00ea7035
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/tools/networking/trurl/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/trurl/default.nix b/pkgs/tools/networking/trurl/default.nix
index 1d8ac07d9feb..9d1b24a71cd3 100644
--- a/pkgs/tools/networking/trurl/default.nix
+++ b/pkgs/tools/networking/trurl/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, curl, python3, python3Packages }:
+{ lib, stdenv, fetchFromGitHub, curl, python3, python3Packages, trurl, testers }:
 
 stdenv.mkDerivation rec {
   pname = "trurl";
@@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
   nativeCheckInputs = [ python3 python3Packages.packaging ];
   checkTarget = "test";
 
+  passthru.tests.version = testers.testVersion {
+    package = trurl;
+  };
+
   meta = with lib; {
     description = "A command line tool for URL parsing and manipulation";
     homepage = "https://curl.se/trurl";
