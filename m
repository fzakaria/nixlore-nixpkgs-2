From: "Weathercold" <weathercold.scr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vscodium-insiders: init at 1.73.0.22295-insider
Date: Mon, 24 Oct 2022 15:48:52 +0000
Message-ID: <197584.patch.4818fbdb087d@nixpkgs.nixlore.dev>
In-Reply-To: <197584@nixpkgs.nixlore.dev>
References: <197584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197584/commits/4818fbdb087d0604bfc3c5e7e5759693f88cd8a6
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/update-vscodium.sh         | 40 +++++++++++--------
 pkgs/applications/editors/vscode/vscodium.nix | 39 +++++++++++-------
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 50 insertions(+), 31 deletions(-)

diff --git a/pkgs/applications/editors/vscode/update-vscodium.sh b/pkgs/applications/editors/vscode/update-vscodium.sh
index c7d9c1068b14..55838437bc13 100755
--- a/pkgs/applications/editors/vscode/update-vscodium.sh
+++ b/pkgs/applications/editors/vscode/update-vscodium.sh
@@ -16,25 +16,31 @@ fi
 
 update_vscodium () {
   VSCODIUM_VER=$1
-  ARCH=$2
-  ARCH_LONG=$3
-  ARCHIVE_FMT=$4
-  VSCODIUM_URL="https://github.com/VSCodium/vscodium/releases/download/${VSCODIUM_VER}/VSCodium-${ARCH}-${VSCODIUM_VER}.${ARCHIVE_FMT}"
+  IS_INSIDERS=$2
+  ARCH=$3
+  ARCH_LONG=$4
+  ARCHIVE_FMT=$5
+  CHANNEL=$($IS_INSIDERS && echo "insider" || echo "stable")
+  CHANNEL_SUFFIX=$($IS_INSIDERS && echo "-insiders" || echo "")
+  VSCODIUM_URL="https://github.com/VSCodium/vscodium${CHANNEL_SUFFIX}/releases/download/${VSCODIUM_VER}/VSCodium-${ARCH}-${VSCODIUM_VER}.${ARCHIVE_FMT}"
   VSCODIUM_SHA256=$(nix-prefetch-url ${VSCODIUM_URL})
-  sed -i "s/${ARCH_LONG} = \".\{52\}\"/${ARCH_LONG} = \"${VSCODIUM_SHA256}\"/" "$ROOT/vscodium.nix"
+  sed -i "s/${CHANNEL}-${ARCH_LONG} = \".\{52\}\"/${CHANNEL}-${ARCH_LONG} = \"${VSCODIUM_SHA256}\"/" "$ROOT/vscodium.nix"
 }
 
 # VSCodium
 
-VSCODIUM_VER=$(curl -Ls -w %{url_effective} -o /dev/null https://github.com/VSCodium/vscodium/releases/latest | awk -F'/' '{print $NF}')
-sed -i "s/version = \".*\"/version = \"${VSCODIUM_VER}\"/" "$ROOT/vscodium.nix"
-
-update_vscodium $VSCODIUM_VER linux-x64 x86_64-linux tar.gz
-
-update_vscodium $VSCODIUM_VER darwin-x64 x86_64-darwin zip
-
-update_vscodium $VSCODIUM_VER linux-arm64 aarch64-linux tar.gz
-
-update_vscodium $VSCODIUM_VER darwin-arm64 aarch64-darwin zip
-
-update_vscodium $VSCODIUM_VER linux-armhf armv7l-linux tar.gz
+VSCODIUM_STABLE_VER=$(curl -Ls -w %{url_effective} -o /dev/null https://github.com/VSCodium/vscodium/releases/latest | awk -F'/' '{print $NF}')
+VSCODIUM_INSIDERS_VER=$(curl -Ls -w %{url_effective} -o /dev/null https://github.com/VSCodium/vscodium-insiders/releases/latest | awk -F'/' '{print $NF}')
+sed -i "s/version = if isInsiders then \".*\" else \".*\"/version = if isInsiders then \"${VSCODIUM_INSIDERS_VER}\" else \"${VSCODIUM_STABLE_VER}\"/" "$ROOT/vscodium.nix"
+
+update_vscodium $VSCODIUM_STABLE_VER false linux-x64 x86_64-linux tar.gz
+update_vscodium $VSCODIUM_STABLE_VER false darwin-x64 x86_64-darwin zip
+update_vscodium $VSCODIUM_STABLE_VER false linux-arm64 aarch64-linux tar.gz
+update_vscodium $VSCODIUM_STABLE_VER false darwin-arm64 aarch64-darwin zip
+update_vscodium $VSCODIUM_STABLE_VER false linux-armhf armv7l-linux tar.gz
+
+update_vscodium $VSCODIUM_INSIDERS_VER true linux-x64 x86_64-linux tar.gz
+update_vscodium $VSCODIUM_INSIDERS_VER true darwin-x64 x86_64-darwin zip
+update_vscodium $VSCODIUM_INSIDERS_VER true linux-arm64 aarch64-linux tar.gz
+update_vscodium $VSCODIUM_INSIDERS_VER true darwin-arm64 aarch64-darwin zip
+update_vscodium $VSCODIUM_INSIDERS_VER true linux-armhf armv7l-linux tar.gz
diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index 5d49c3730165..1dfe7f965f2e 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -1,8 +1,13 @@
-{ lib, stdenv, callPackage, fetchurl, nixosTests, commandLineArgs ? "" }:
+{ stdenv, lib, callPackage, fetchurl, nixosTests
+, isInsiders ? false
+, commandLineArgs ? ""
+}:
 
 let
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
+  channel = if isInsiders then "insider" else "stable";
+  channelSuffix = lib.optionalString isInsiders "-insiders";
 
   plat = {
     x86_64-linux = "linux-x64";
@@ -15,12 +20,18 @@ let
   archive_fmt = if stdenv.isDarwin then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "1qchwn6dccmq81bmz4zpv5pc6g2gyd7avi9hi1dd099jcxl9xgc8";
-    x86_64-darwin = "099s32kbv64s90jy1yrafwmn49f80x4qzq3kwpwpkp6vfsclvnvw";
-    aarch64-linux = "1a1rp0gki86dw03lhlnn5l378jd6z7v736x17qsbyc3qfm5schil";
-    aarch64-darwin = "153jp14zjzrdw4nwfg9mja0vy9m376dfxf2d6iwb7gl6byvqa1jj";
-    armv7l-linux = "1g5dxcly41bxdnfvmybwxrlf2qm3lkb3k0i538wfwxzy8k73i5h5";
-  }.${system} or throwSystem;
+    stable-x86_64-linux = "0bc95mdl19la63yvqrpfcvq9sx68wfv60a3xrz2z5lk308khfpr6";
+    stable-x86_64-darwin = "0qb8610ilf69j0zl7z031bmqdsxsj15w1maz7lx0z09yrdyvgi7c";
+    stable-aarch64-linux = "157arn7wsxgh3qr4bzhy75y7zw9qwz1zch7ny36kr53135d2nhz6";
+    stable-aarch64-darwin = "0dwzqv1j1gcjyc1w41f9k1pijazr62r569arh4l53xi7amrp7hx8";
+    stable-armv7l-linux = "1lam1z8hqdav4al07d1ahq4qh2npv191n2gqpdxg5b1fs7zv3k85";
+
+    insider-x86_64-linux = "10dp68wl6vba2sgka4j6bkr2vzbmgcq2lppp1nhqm9fh4skixvl6";
+    insider-x86_64-darwin = "0n6fyz0ij26bd0xchg92i3qgrgf41xqsx0hr727img9lccpc0hvi";
+    insider-aarch64-linux = "1ay5scqcmd7mz16l83xbfim2h51nyvz0s1v1yjzyz0p7gqaig994";
+    insider-aarch64-darwin = "0l97i5zc3r422ph29dpq0d1h2yy99r74jy4w7w5lcyc2khi55xlb";
+    insider-armv7l-linux = "19s13shbr6v6dllpaq4rpmlcj0dysx1p9lgfpcarjdwsca5a03gn";
+  }."${channel}-${system}" or throwSystem;
 
   sourceRoot = if stdenv.isDarwin then "" else ".";
 in
@@ -29,15 +40,15 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.72.2.22286";
+    version = if isInsiders then "1.73.0.22295-insider" else "1.72.2.22289";
     pname = "vscodium";
 
-    executableName = "codium";
-    longName = "VSCodium";
-    shortName = "vscodium";
+    executableName = "codium" + channelSuffix;
+    longName = "VSCodium" + lib.optionalString isInsiders " - Insiders";
+    shortName = "Codium" + lib.optionalString isInsiders " - Insiders";
 
     src = fetchurl {
-      url = "https://github.com/VSCodium/vscodium/releases/download/${version}/VSCodium-${plat}-${version}.${archive_fmt}";
+      url = "https://github.com/VSCodium/vscodium${channelSuffix}/releases/download/${version}/VSCodium-${plat}-${version}.${archive_fmt}";
       inherit sha256;
     };
 
@@ -61,8 +72,8 @@ in
       downloadPage = "https://github.com/VSCodium/vscodium/releases";
       license = licenses.mit;
       sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-      maintainers = with maintainers; [ synthetica turion bobby285271 ];
-      mainProgram = "codium";
+      maintainers = with maintainers; [ synthetica turion bobby285271 weathercold ];
+      mainProgram = "codium" + channelSuffix;
       platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" "armv7l-linux" ];
     };
   }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index abb48c045137..bad60a7ac43a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32574,6 +32574,8 @@ with pkgs;
   vscode-extensions = recurseIntoAttrs (callPackage ../applications/editors/vscode/extensions { });
 
   vscodium = callPackage ../applications/editors/vscode/vscodium.nix { };
+  vscodium-insiders = vscodium.override { isInsiders = true; };
+
   vscodium-fhs = vscodium.fhs;
   vscodium-fhsWithPackages = vscodium.fhsWithPackages;
 
