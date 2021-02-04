From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clojure-lsp: add tests
Date: Thu, 04 Feb 2021 03:09:10 +0000
Message-ID: <111864.patch.cd98c0e4baaf@nixpkgs.nixlore.dev>
In-Reply-To: <111864@nixpkgs.nixlore.dev>
References: <111864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111864/commits/cd98c0e4baafaa8c3abd6701c8468c26d6683e49
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/clojure-lsp/default.nix           | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
index b282deb6cd07..e8f36596efad 100644
--- a/pkgs/development/tools/misc/clojure-lsp/default.nix
+++ b/pkgs/development/tools/misc/clojure-lsp/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, graalvm11-ce }:
+{ lib, stdenv, fetchurl, fetchFromGitHub, graalvm11-ce, babashka }:
 
 stdenv.mkDerivation rec {
   pname = "clojure-lsp";
@@ -9,6 +9,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-fLwubRwWa1fu37bdkaCr2uZK79z37wqPLToOb5BlegY=";
   };
 
+  # For tests
+  ghSrc = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = "1ydf8bgwvjp77wyhjqwzn7crpn5hxmq701czlkhpm5ablnxcwhn7";
+  };
+
   dontUnpack = true;
 
   buildInputs = [ graalvm11-ce ];
@@ -21,6 +29,7 @@ stdenv.mkDerivation rec {
           "-J-Dclojure.spec.skip-macros=true"
           "-H:+ReportExceptionStackTraces"
           "--enable-url-protocols=jar"
+          # TODO: Enable in GraalVM 21.0.0
           # "-H:+InlineBeforeAnalysis"
           "-H:Log=registerResource:"
           "--verbose"
@@ -49,8 +58,9 @@ stdenv.mkDerivation rec {
     install -Dm755 clojure-lsp $out/bin/clojure-lsp
   '';
 
-  installCheckPhase = ''
-    $out/bin/clojure-lsp --version
+  doCheck = true;
+  checkPhase = ''
+    ${babashka}/bin/bb ${ghSrc}/integration-test/run-all.clj ./clojure-lsp
   '';
 
   meta = with lib; {
