From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mynewt-newtmgr: add testers.testVersion
Date: Wed, 14 Sep 2022 21:20:33 +0000
Message-ID: <191233.patch.83f68ad36e20@nixpkgs.nixlore.dev>
In-Reply-To: <191233@nixpkgs.nixlore.dev>
References: <191233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191233/commits/83f68ad36e2066f3c5b410ec76f4779cf4835882
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mynewt-newtmgr/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/misc/mynewt-newtmgr/default.nix b/pkgs/tools/misc/mynewt-newtmgr/default.nix
index aa0090373b10..afc038e96382 100644
--- a/pkgs/tools/misc/mynewt-newtmgr/default.nix
+++ b/pkgs/tools/misc/mynewt-newtmgr/default.nix
@@ -2,6 +2,8 @@
 , buildGoModule
 , fetchFromGitHub
 , stdenv
+, testers
+, mynewt-newtmgr
 }:
 
 buildGoModule rec {
@@ -17,6 +19,11 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-+vOZoueoMqlGnopLKc6pCgTmcgI34pxaMNbr6Y+JCfQ=";
 
+  passthru.tests.version = testers.testVersion {
+    package = mynewt-newtmgr;
+    command = "newtmgr version";
+  };
+
   meta = with lib; {
     homepage = "https://mynewt.apache.org/";
     description = "Tool to communicate with devices running Mynewt OS";
