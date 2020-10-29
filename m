From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] reintroduce cycle, find other way to break
Date: Thu, 29 Oct 2020 05:07:05 +0000
Message-ID: <101993.patch.e07dbedcfaf2@nixpkgs.nixlore.dev>
In-Reply-To: <101993@nixpkgs.nixlore.dev>
References: <101993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101993/commits/e07dbedcfaf27405ba2943b388bec98bdbc961e4
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/cross/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index cbe28bef5f18..50fdef87f0b4 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -68,7 +68,7 @@ in lib.init bootStages ++ [
            else if crossSystem.useLLVM or false
              then buildPackages.llvmPackages_8.lldClang
            else if crossSystem.isZ80
-             then buildPackages.z88dk-unwrapped
+             then buildPackages.z88dk
            else buildPackages.gcc;
 
       extraNativeBuildInputs = old.extraNativeBuildInputs
