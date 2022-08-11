From: "Josep Lluis Giralt D'Lacoste" <josepgiraltdlacoste@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] yabai: 3.3.10 -> 4.0.1
Date: Thu, 11 Aug 2022 14:55:39 +0000
Message-ID: <186108.patch.8f94f9871498@nixpkgs.nixlore.dev>
In-Reply-To: <186108@nixpkgs.nixlore.dev>
References: <186108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186108/commits/8f94f9871498531b2f368a48f8ffd29991bc095f
X-GitHub-Login: gilacost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test 2
---
 pkgs/os-specific/darwin/yabai/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index b1c6fc4767d8..9b837cb435ce 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -1,5 +1,10 @@
 { lib, stdenv, fetchFromGitHub, darwin, xxd }:
-stdenv.mkDerivation rec {
+let
+  replace = {
+    "aarch64-darwin" = "--replace '-arch x86_64' ''";
+    "x86_64-darwin" = "--replace '-arch arm64e' '' --replace '-arch arm64' ''";
+  }.${stdenv.system};
+in stdenv.mkDerivation rec {
   pname = "yabai";
   version = "4.0.1";
 
@@ -12,7 +17,8 @@ stdenv.mkDerivation rec {
 
   prePatch = ''
     substituteInPlace Makefile \
-        --replace 'xcrun clang' clang
+        --replace 'xcrun clang' clang \
+        ${replace}
   '';
 
   nativeBuildInputs = [ xxd ];
