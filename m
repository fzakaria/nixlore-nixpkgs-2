From: "Vasil S. Diadov" <vasil.s.d@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tools/misc/smc - updated to version 7.6.0
Date: Wed, 23 Aug 2023 09:17:42 +0000
Message-ID: <250934.patch.b4059149a726@nixpkgs.nixlore.dev>
In-Reply-To: <250934@nixpkgs.nixlore.dev>
References: <250934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250934/commits/b4059149a7266e782f284cc2e56717ed51e928bf
X-GitHub-Login: vasil-sd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/smc/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/smc/default.nix b/pkgs/tools/misc/smc/default.nix
index f3db213c84fe3..272c3b6ab77a4 100644
--- a/pkgs/tools/misc/smc/default.nix
+++ b/pkgs/tools/misc/smc/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "smc";
-  version = "6.6.3";
+  version = "7.6.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/smc/smc/${lib.replaceStrings ["."] ["_"] version}/smc_${lib.replaceStrings ["."] ["_"] version}.tgz";
-    sha256 = "1gv0hrgdl4wp562virpf9sib6pdhapwv4zvwbl0d5f5xyx04il11";
+    url = "mirror://sourceforge/project/smc/SMC%20${version}/smc_${lib.replaceStrings ["."] ["_"] version}.tgz";
+    sha256 = "2e1db2884a01370e58b1d78758a9e9478f68a3129ac7801a56baed26852ed5d2";
   };
 
   # Prebuilt Java package.
@@ -18,9 +18,8 @@ stdenv.mkDerivation rec {
     mkdir -p "$out/share/java"
 
     cp bin/Smc.jar "$out/share/java/"
-    cp -r examples/ docs/ tools/ README.txt LICENSE.txt "$out/share/smc/"
+    cp -r docs/ tools/ README.txt LICENSE.txt "$out/share/smc/"
     cp -r lib/* "$out/share/smc/lib/"
-    cp misc/smc.ico "$out/share/icons/"
 
     cat > "$out/bin/smc" << EOF
     #!${runtimeShell}
