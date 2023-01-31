From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain: add withIasl option
Date: Tue, 31 Jan 2023 18:47:21 +0000
Message-ID: <213825.patch.6a73e4303e0f@nixpkgs.nixlore.dev>
In-Reply-To: <213825@nixpkgs.nixlore.dev>
References: <213825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213825/commits/6a73e4303e0f21bb60145206ef71c686b2e7e889
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add option to build iasl and enable by default. Needed by ACPI platforms.
- Move make flags into makeFlags parameter
---
 .../tools/misc/coreboot-toolchain/default.nix          | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index f204b28ee1df..03770483a324 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -15,6 +15,7 @@ let
     , stdenvNoCC
     , zlib
     , withAda ? true
+    , withIasl ? true
     }:
 
     stdenvNoCC.mkDerivation rec {
@@ -54,11 +55,16 @@ let
         patchShebangs util/genbuild_h/genbuild_h.sh
       '';
 
-      buildPhase = ''
+      preBuild = ''
         export CROSSGCC_VERSION=$(cat .crossgcc_version)
-        make crossgcc-${arch} CPUS=$NIX_BUILD_CORES DEST=$out
       '';
 
+      makeFlags = [
+        "crossgcc-${arch}"
+        "CPUS=$(NIX_BUILD_CORES)"
+        "DEST=$(out)"
+      ] ++ (lib.optionals withIasl [ "iasl" ]);
+
       meta = with lib; {
         homepage = "https://www.coreboot.org";
         description = "coreboot toolchain for ${arch} targets";
