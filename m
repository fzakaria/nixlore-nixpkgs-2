From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btop: reenable stackprotector on aarch64-darwin
Date: Sun, 04 Sep 2022 20:24:22 +0000
Message-ID: <189772.patch.aa9b769451c5@nixpkgs.nixlore.dev>
In-Reply-To: <189772@nixpkgs.nixlore.dev>
References: <189772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189772/commits/aa9b769451c5b65751b4ae6351030e9b34ebd0af
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original error that required disabling the stack protector on
aarch64-darwin has been fixed in GCC.
---
 pkgs/tools/system/btop/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
index 8c2c248fc97e..092163f68c77 100644
--- a/pkgs/tools/system/btop/default.nix
+++ b/pkgs/tools/system/btop/default.nix
@@ -18,8 +18,6 @@ stdenv.mkDerivation rec {
     sha256 = hash;
   };
 
-  hardeningDisable = lib.optionals (stdenv.isAarch64 && stdenv.isDarwin) [ "stackprotector" ];
-
   ADDFLAGS = with darwin.apple_sdk.frameworks;
     lib.optional stdenv.isDarwin
       "-F${IOKit}/Library/Frameworks/";
