From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xtensor: add xsimd10 as dependency, except for aarch64-linux
Date: Wed, 12 Apr 2023 15:30:51 +0000
Message-ID: <225904.patch.27a935d0710a@nixpkgs.nixlore.dev>
In-Reply-To: <225904@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904/commits/27a935d0710a53715d79379e47da8cc95ef19c15
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xtensor/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/xtensor/default.nix b/pkgs/development/libraries/xtensor/default.nix
index 347e4ed63166..7873da993fde 100644
--- a/pkgs/development/libraries/xtensor/default.nix
+++ b/pkgs/development/libraries/xtensor/default.nix
@@ -7,8 +7,10 @@
 , enableBoundChecks ? false # Broadcasts don't pass bound checks
 , nlohmann_json
 , xtl
-# We don't support xsimd yet due to:
+# Although this dependency is of the same GitHub organization, xtensor don't
+# support xsimd 11 yet, see:
 # https://github.com/xtensor-stack/xtensor/issues/2721
+, xsimd10
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [
     nlohmann_json
     xtl
+  ] ++ lib.optionals (!(stdenv.isAarch64 && stdenv.isLinux)) [
+    # xsimd support is broken on aarch64-linux, see:
+    # https://github.com/xtensor-stack/xsimd/issues/945
+    xsimd10
   ];
 
   cmakeFlags = let
