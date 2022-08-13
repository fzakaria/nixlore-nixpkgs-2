From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harePackages.hare: fix evaluation for riscv
Date: Sat, 13 Aug 2022 11:45:30 +0000
Message-ID: <186427.patch.3133c979f9a4@nixpkgs.nixlore.dev>
In-Reply-To: <186427@nixpkgs.nixlore.dev>
References: <186427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186427/commits/3133c979f9a432af01679a277c6b042309f3def0
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/hare/hare/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/hare/hare/default.nix b/pkgs/development/compilers/hare/hare/default.nix
index 9411f4e4e905..2c6b8da6e342 100644
--- a/pkgs/development/compilers/hare/hare/default.nix
+++ b/pkgs/development/compilers/hare/hare/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       arch =
         if stdenv.isx86_64 then "x86_64"
         else if stdenv.isAarch64 then "aarch64"
-        else if stdenv.isRiscV64 then "riscv64"
+        else if stdenv.hostPlatform.isRiscV && stdenv.is64bit then "riscv64"
         else "unsupported";
       platform =
         if stdenv.isLinux then "linux"
