From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: 1.66.2 -> 1.67.1
Date: Wed, 11 May 2022 11:07:46 +0000
Message-ID: <172549.patch.3cfa72c48590@nixpkgs.nixlore.dev>
In-Reply-To: <172549@nixpkgs.nixlore.dev>
References: <172549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172549/commits/3cfa72c485906c1115d0ac9628cc1fe3a8d2859b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that upstream has no updates for armv7l-linux.
Fixes CVE-2022-30129.
---
 .../editors/vscode/update-vscodium.sh            |  8 ++++++--
 pkgs/applications/editors/vscode/vscodium.nix    | 16 +++++++++++-----
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vscode/update-vscodium.sh b/pkgs/applications/editors/vscode/update-vscodium.sh
index c7d9c1068b14..baa2f47042ce 100755
--- a/pkgs/applications/editors/vscode/update-vscodium.sh
+++ b/pkgs/applications/editors/vscode/update-vscodium.sh
@@ -27,7 +27,11 @@ update_vscodium () {
 # VSCodium
 
 VSCODIUM_VER=$(curl -Ls -w %{url_effective} -o /dev/null https://github.com/VSCodium/vscodium/releases/latest | awk -F'/' '{print $NF}')
-sed -i "s/version = \".*\"/version = \"${VSCODIUM_VER}\"/" "$ROOT/vscodium.nix"
+
+# TODO: update this as soon as the armv7l-linux build is fixed
+# https://github.com/VSCodium/vscodium/issues/1072
+# sed -i "s/version = \".*\"/version = \"${VSCODIUM_VER}\"/" "$ROOT/vscodium.nix"
+sed -i "s/version = .*/version = if stdenv.isAarch32 then \"1.66.2\" else \"${VSCODIUM_VER}\";/" "$ROOT/vscodium.nix"
 
 update_vscodium $VSCODIUM_VER linux-x64 x86_64-linux tar.gz
 
@@ -37,4 +41,4 @@ update_vscodium $VSCODIUM_VER linux-arm64 aarch64-linux tar.gz
 
 update_vscodium $VSCODIUM_VER darwin-arm64 aarch64-darwin zip
 
-update_vscodium $VSCODIUM_VER linux-armhf armv7l-linux tar.gz
+# update_vscodium $VSCODIUM_VER linux-armhf armv7l-linux tar.gz
diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index 633688567aea..ab8d06715ddc 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -14,10 +14,10 @@ let
   archive_fmt = if stdenv.isDarwin then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "1i76ix318y6b2dcfnisg13bp5d7nzvcx7zcpl94mkrn974db30pn";
-    x86_64-darwin = "1qk1vykl838vwsffyjpazx7x9ajwxczpgz5vhch16iikfz2vh1vk";
-    aarch64-linux = "13jifiqn2v17d6vwacq6aib1lzyp2021kjdswkp7wpx6ck5lkm21";
-    aarch64-darwin = "1jgmvw52hp2zfvk6z51yni4vn7wfq63gsih42mzadg5a1b2fr9rx";
+    x86_64-linux = "0hsq3b8j58xjl8pkrd5x3qh0lsl9gwbd9wgvhzlnx2h94iasr1v5";
+    x86_64-darwin = "04fbl8kp3af7xcicx17ay2piwy4y3yiyn9723hlmmf7s359rr1wn";
+    aarch64-linux = "0jljsa61zr3symfdsjx9jj4s3y1kqslxh8gc1gqx45zlm5rzr7k8";
+    aarch64-darwin = "1swkc0qb1xif8hj6cjp3jq1iqdfqsa681hhp7mxvrpqg0i2zppk3";
     armv7l-linux = "1zhriscsmfcsagsp2ds0fn316fybs5f2f2r3w5q29jwczgcnlam4";
   }.${system};
 
@@ -28,7 +28,10 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.66.2";
+    #
+    # No new release for armv7l-linux
+    # https://github.com/VSCodium/vscodium/issues/1072
+    version = if stdenv.isAarch32 then "1.66.2" else "1.67.1";
     pname = "vscodium";
 
     executableName = "codium";
@@ -62,5 +65,8 @@ in
       maintainers = with maintainers; [ synthetica turion bobby285271 ];
       mainProgram = "codium";
       platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" "armv7l-linux" ];
+      knownVulnerabilities = lib.optionals (lib.versionOlder version "1.67.1") [
+        "CVE-2022-30129"
+      ];
     };
   }
