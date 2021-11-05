From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] makeWrapperAuto: filter out null inputs
Date: Fri, 05 Nov 2021 09:15:18 +0000
Message-ID: <144722.patch.240f8fe8ce4b@nixpkgs.nixlore.dev>
In-Reply-To: <144722@nixpkgs.nixlore.dev>
References: <144722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144722/commits/240f8fe8ce4b14f0c275837eaf371d3dbc5a8eec
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix | 2 +-
 pkgs/top-level/all-packages.nix                              | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix b/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix
index 6e8cc12bd094..31dec4c47bb3 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix
+++ b/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix
@@ -17,7 +17,7 @@
   }: let
     inputsWrapInfo = lib.concatStringsSep " " (
       builtins.map (input: "${lib.getDev input}/nix-support/wrappers.json") (
-        buildInputs ++ propagatedBuildInputs
+        builtins.filter (x: !builtins.isNull x) (buildInputs ++ propagatedBuildInputs)
       )
     );
     envInfoFile = builtins.toFile "env-info.json" (builtins.toJSON envInfo);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c7b94e3573d..2c21d956aebf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3933,7 +3933,7 @@ with pkgs;
 
   cksfv = callPackage ../tools/networking/cksfv { };
 
-  clementine = libsForQt514.callPackage ../applications/audio/clementine {
+  clementine = libsForQt5.callPackage ../applications/audio/clementine {
     protobuf = protobuf3_14;
   };
 
