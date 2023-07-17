From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nickel: disable checks on Darwin
Date: Mon, 17 Jul 2023 14:57:42 +0000
Message-ID: <243989.patch.a40bd9c7484b@nixpkgs.nixlore.dev>
In-Reply-To: <243989@nixpkgs.nixlore.dev>
References: <243989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243989/commits/a40bd9c7484b0cf3d9cc66093aee29f17d78741f
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround to address build issue introduced in 1.1.1 update.
---
 pkgs/development/interpreters/nickel/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/nickel/default.nix b/pkgs/development/interpreters/nickel/default.nix
index d74bfbc4f380..ea69852b7ab5 100644
--- a/pkgs/development/interpreters/nickel/default.nix
+++ b/pkgs/development/interpreters/nickel/default.nix
@@ -3,13 +3,14 @@
 , fetchFromGitHub
 , python3
 , nix-update-script
+, stdenv
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "nickel";
   version = "1.1.1";
 
-  src  = fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "tweag";
     repo = pname;
     rev = "refs/tags/${version}";
@@ -24,6 +25,9 @@ rustPlatform.buildRustPackage rec {
     python3
   ];
 
+  # Disable checks on Darwin because of issue described in https://github.com/tweag/nickel/pull/1454
+  doCheck = !stdenv.isDarwin;
+
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
