From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fix infinite recursion, but missing cc.libc
Date: Thu, 29 Oct 2020 05:07:03 +0000
Message-ID: <101993.patch.6f98129d9d94@nixpkgs.nixlore.dev>
In-Reply-To: <101993@nixpkgs.nixlore.dev>
References: <101993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101993/commits/6f98129d9d9444681de67fa57f3ff982114ded27
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/cross/default.nix   | 2 +-
 pkgs/top-level/all-packages.nix | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index 50fdef87f0b4..cbe28bef5f18 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -68,7 +68,7 @@ in lib.init bootStages ++ [
            else if crossSystem.useLLVM or false
              then buildPackages.llvmPackages_8.lldClang
            else if crossSystem.isZ80
-             then buildPackages.z88dk
+             then buildPackages.z88dk-unwrapped
            else buildPackages.gcc;
 
       extraNativeBuildInputs = old.extraNativeBuildInputs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8de59674829..db505cae190b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9979,7 +9979,8 @@ in
     cc = z88dk-unwrapped;
     extraBuildCommands = ''
       wrap zcc $wrapper $ccPath/zcc
-      export named_cc=zcc
+      export named_cc=$out/cc
+      wrapProgram '${cc}/bin/zcc' $out/bin/cc
     '';
   };
 
