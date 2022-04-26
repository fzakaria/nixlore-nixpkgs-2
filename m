From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] Fixed typo
Date: Tue, 26 Apr 2022 16:27:53 +0000
Message-ID: <170443.patch.efe02545a678@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443/commits/efe02545a678927e329cb74248eef6643f6f4cbe
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue5/fhs/default.nix | 2 +-
 pkgs/games/ue5/fhsenv.nix      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ue5/fhs/default.nix b/pkgs/games/ue5/fhs/default.nix
index e7db6a75297d..b4b424dc179b 100644
--- a/pkgs/games/ue5/fhs/default.nix
+++ b/pkgs/games/ue5/fhs/default.nix
@@ -7,7 +7,7 @@ args@{ name, runScript ? "bash", extraInstallCommands ? "", meta ? {}, passthru
 let
   env = buildFHSEnv (removeAttrs args [ "runScript" "extraInstallCommands" "meta" "passthru" ]);
 
-  chrootenv = callPackage ./chrootenv {};
+  chrootenv = callPackage ../../../build-support/build-fhs-userenv/chrootenv {};
 
   init = run: writeScript "${name}-init" ''
     #! ${stdenv.shell}
diff --git a/pkgs/games/ue5/fhsenv.nix b/pkgs/games/ue5/fhsenv.nix
index ee5bc0eff8e0..d893be42bb06 100644
--- a/pkgs/games/ue5/fhsenv.nix
+++ b/pkgs/games/ue5/fhsenv.nix
@@ -1,4 +1,4 @@
-{ callPackage ... }:
+{ callPackage, ... }:
 
 (callPackage ./fhs {} {
   name = "build-ue5";
