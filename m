From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <stan.pitucha@envato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fnc: fix clang build
Date: Fri, 17 Feb 2023 11:31:58 +0000
Message-ID: <216781.patch.bc485d9e2620@nixpkgs.nixlore.dev>
In-Reply-To: <216781@nixpkgs.nixlore.dev>
References: <216781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216781/commits/bc485d9e26201f28132af6573ae34a00be3d53e9
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the gcc-specific option on gcc only.
---
 pkgs/applications/version-management/fnc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/fnc/default.nix b/pkgs/applications/version-management/fnc/default.nix
index 7fd1b34d4560..b74200a6919c 100644
--- a/pkgs/applications/version-management/fnc/default.nix
+++ b/pkgs/applications/version-management/fnc/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
-  NIX_CFLAGS_COMPILE = [
+  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [
     # Needed with GCC 12
     "-Wno-error=maybe-uninitialized"
   ];
