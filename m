From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obb: switch to fetchFromGitHub
Date: Wed, 05 Jan 2022 13:44:29 +0000
Message-ID: <153601.patch.b65eb7ec8481@nixpkgs.nixlore.dev>
In-Reply-To: <153601@nixpkgs.nixlore.dev>
References: <153601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153601/commits/b65eb7ec84816acba5b6b5721fd6a3cdddf160a3
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/clojure/obb.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/obb.nix b/pkgs/development/interpreters/clojure/obb.nix
index 3e0a63b5e28c..2b37428b25ba 100644
--- a/pkgs/development/interpreters/clojure/obb.nix
+++ b/pkgs/development/interpreters/clojure/obb.nix
@@ -7,6 +7,7 @@
 , git
 , jdk
 , callPackage
+, fetchFromGitHub
 , makeWrapper
 , runCommand }:
 
@@ -14,9 +15,11 @@ stdenv.mkDerivation rec {
   pname = "obb";
   version = "0.0.1";
 
-  src = fetchurl {
-    url = "https://github.com/babashka/${pname}/archive/refs/tags/v${version}.tar.gz";
-    sha256 = "sha256-ZVd3VCJ7vdQGQ7iY5v2b+gRX/Ni0/03hzqBElqpPvpI=";
+  src = fetchFromGitHub {
+    owner = "babashka";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-WxQjBg6el6XMiHTurmSo1GgZnTdaJjRmcV3+3X4yohc=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
