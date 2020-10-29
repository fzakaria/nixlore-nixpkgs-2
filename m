From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] bintools-wrapper refactor
Date: Thu, 29 Oct 2020 05:07:04 +0000
Message-ID: <101993.patch.d8bc50396e98@nixpkgs.nixlore.dev>
In-Reply-To: <101993@nixpkgs.nixlore.dev>
References: <101993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101993/commits/d8bc50396e98b80833b836bc2154d5a6569c0a3c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index deccd1df3a51..b85247148c74 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -306,9 +306,7 @@ stdenv.mkDerivation {
     ''
 
     + optionalString (libc != null && targetPlatform.isZ80) ''
-      for isa in z80; do
-        echo "-L${getLib libc}/z80/lib/$isa" >> $out/nix-support/libc-cflags
-      done
+      echo "-L${getLib libc}/z80/lib/z80" >> $out/nix-support/libc-cflags
     ''
 
     + ''
