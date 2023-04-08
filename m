From: "gilice" <104317939+gilice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fluffychat: fix version number on package search
Date: Sat, 08 Apr 2023 13:21:42 +0000
Message-ID: <225286.patch.2741fe2ac110@nixpkgs.nixlore.dev>
In-Reply-To: <225286@nixpkgs.nixlore.dev>
References: <225286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225286/commits/2741fe2ac110e33b9fd1b7713998a4dfe5dbae22
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version number wouldn't show up because search.nixos.org
doesn't see the inherited variable.
---
 .../networking/instant-messengers/fluffychat/default.nix     | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
index 28ffece57a40..7064a32365e1 100644
--- a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
@@ -13,15 +13,14 @@
 }:
 
 let
-  version = "1.10.0";
   # map of nix platform -> expected url platform
   platformMap = {
     x86_64-linux = "linux-x86";
     aarch64-linux = "linux-arm64";
   };
 in
-stdenv.mkDerivation {
-  inherit version;
+stdenv.mkDerivation rec {
+  version = "1.10.0";
   name = "fluffychat";
 
   src = fetchzip {
