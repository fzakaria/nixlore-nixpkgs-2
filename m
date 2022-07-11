From: =?utf-8?q?Kristoffer_F=C3=B8llesdal?= <kfollesdal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-functions-core-tools: 3.0.3785 -> 4.0.4736
Date: Mon, 11 Jul 2022 15:33:36 +0000
Message-ID: <181126.patch.581f79afa8c5@nixpkgs.nixlore.dev>
In-Reply-To: <181126@nixpkgs.nixlore.dev>
References: <181126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181126/commits/581f79afa8c56597bbf03923e17ffcf5b1732ce2
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/azure-functions-core-tools/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
index 6693d83e1f14..542249a450fc 100644
--- a/pkgs/development/tools/azure-functions-core-tools/default.nix
+++ b/pkgs/development/tools/azure-functions-core-tools/default.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation rec {
   pname = "azure-functions-core-tools";
-  version = "3.0.3785";
+  version = "4.0.4736";
 
   src = fetchurl {
     url = "https://github.com/Azure/${pname}/releases/download/${version}/Azure.Functions.Cli.linux-x64.${version}.zip";
-    sha256 = "sha256-NdTEFQaG8eFengjzQr51ezehIHFvQZqmrjpjWk4vZKo=";
+    sha256 = "sha256-9b93nqvaMUjMfmB8WoVuQBHOEfFwkq94cAOfdTGD6WA=";
   };
 
   nativeBuildInputs = [
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp -prd *.dll *.so gozip func $out/bin
+    cp -prd * $out/bin
     patchelf \
       --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       --set-rpath "${libPath}" "$out/bin/func"
