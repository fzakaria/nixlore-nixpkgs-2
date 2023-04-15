From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "fluffychat: fix version number on package search"
Date: Sat, 15 Apr 2023 12:12:40 +0000
Message-ID: <226272.patch.fbe34c113c12@nixpkgs.nixlore.dev>
In-Reply-To: <226272@nixpkgs.nixlore.dev>
References: <226272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226272/commits/fbe34c113c12b180d318711588c7ddf988c43f79
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2741fe2ac110e33b9fd1b7713998a4dfe5dbae22.
---
 .../networking/instant-messengers/fluffychat/default.nix     | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
index 7064a32365e1..28ffece57a40 100644
--- a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
@@ -13,14 +13,15 @@
 }:
 
 let
+  version = "1.10.0";
   # map of nix platform -> expected url platform
   platformMap = {
     x86_64-linux = "linux-x86";
     aarch64-linux = "linux-arm64";
   };
 in
-stdenv.mkDerivation rec {
-  version = "1.10.0";
+stdenv.mkDerivation {
+  inherit version;
   name = "fluffychat";
 
   src = fetchzip {
