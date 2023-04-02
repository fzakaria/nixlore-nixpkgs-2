From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-desktop: 0.12.0 -> 1.0.1
Date: Sun, 02 Apr 2023 05:28:06 +0000
Message-ID: <224319.patch.a32cd12eaf5c@nixpkgs.nixlore.dev>
In-Reply-To: <224319@nixpkgs.nixlore.dev>
References: <224319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224319/commits/a32cd12eaf5c1b8386ab7b1b61039b7b55bf5536
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/containers/podman-desktop/compare/v0.12.0...1.0.1

Changelog: https://github.com/containers/podman-desktop/releases/tag/v1.0.1
---
 .../virtualization/podman-desktop/default.nix   | 17 +++++++++++++----
 .../patches/fix-yarn-lock-deterministic.patch   | 13 -------------
 2 files changed, 13 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/podman-desktop/patches/fix-yarn-lock-deterministic.patch

diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
index 30dd54ba85ce..8b5b441b09b1 100644
--- a/pkgs/applications/virtualization/podman-desktop/default.nix
+++ b/pkgs/applications/virtualization/podman-desktop/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchurl
 , fetchYarnDeps
 , yarn
 , fixup_yarn_lock
@@ -12,26 +13,31 @@
 , makeDesktopItem
 }:
 
+let
+  countour = fetchurl {
+    url = "https://raw.githubusercontent.com/projectcontour/contour/v1.24.2/examples/render/contour.yaml";
+    hash = "sha256-52ANbg7VrFmuBTOth+9ZAkj5LmGt+0fTDCltMB8Rfag=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "podman-desktop";
-  version = "0.12.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podman-desktop";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-gEjcI+bfETYZB/pHDXRcNxNVDsbwuqQL1E22fMkIJHI=";
+    sha256 = "sha256-HCxx/L0OOkeSMszxJPWI/0pOePZIyRh2zpROEUG1Whw=";
   };
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    sha256 = "sha256-x0hqNxi6r1i3vBe1tJQl+Oht2St9VIH3Eq27MZLkojA=";
+    sha256 = "sha256-YT6v+kAtkvfaRi5O0+2Nw5mpvdUWuAqSM4hrJUUdc1I=";
   };
 
   patches = [
     # podman should be installed with nix; disable auto-installation
     ./patches/extension-no-download-podman.patch
-    ./patches/fix-yarn-lock-deterministic.patch
   ];
 
   postPatch = ''
@@ -40,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
         --replace 'process.resourcesPath'          "'$out/share/lib/podman-desktop/resources'" \
         --replace '(process as any).resourcesPath' "'$out/share/lib/podman-desktop/resources'"
     done
+    substituteInPlace extensions/kind/scripts/download.ts \
+      --replace 'download(CONTOUR_VERSION, CONTOUR_DEPLOY_PATH, CONTOUR_DEPLOY_FILE);' '// skip download'
+    install -Dm444 ${countour} extensions/kind/src-generated/contour.yaml
   '';
 
   ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
diff --git a/pkgs/applications/virtualization/podman-desktop/patches/fix-yarn-lock-deterministic.patch b/pkgs/applications/virtualization/podman-desktop/patches/fix-yarn-lock-deterministic.patch
deleted file mode 100644
index 5b69f5e4e78d..000000000000
--- a/pkgs/applications/virtualization/podman-desktop/patches/fix-yarn-lock-deterministic.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/yarn.lock b/yarn.lock
-index ae340d04..5acc3fed 100644
---- a/yarn.lock
-+++ b/yarn.lock
-@@ -12753,7 +12753,7 @@ ws@^7.3.1:
-   resolved "https://registry.npmjs.org/ws/-/ws-7.5.7.tgz"
-   integrity sha512-KMvVuFzpKBuiIXW3E4u3mySRO2/mCHSyZDJQM5NQ9Q9KHWHWh0NHgfbRMLLrceUK5qAL4ytALJbpRMjixFZh8A==
- 
--ws@^8.11.0, ws@^8.4.2:
-+ws@^8.11.0, ws@^8.12.0, ws@^8.4.2:
-   version "8.12.0"
-   resolved "https://registry.yarnpkg.com/ws/-/ws-8.12.0.tgz#485074cc392689da78e1828a9ff23585e06cddd8"
-   integrity sha512-kU62emKIdKVeEIOIKVegvqpXMSTAMLJozpHZaJNDYqBjzlSYXQGviYwN1osDLJ9av68qHd4a2oSjd7yD4pacig==
