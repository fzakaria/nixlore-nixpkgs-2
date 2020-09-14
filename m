From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] chromium-extensions.ublock: rename ublock-origin
Date: Mon, 14 Sep 2020 22:51:09 +0000
Message-ID: <98014.patch.193977e15f5a@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014/commits/193977e15f5aadc4b641102997665166c3eca47f
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out by @samuelgrf ublock could be confusing and the author
is fairly consistent in preferring the ublock origin namespace.
---
 pkgs/misc/chromium-extensions/default.nix     |  2 +-
 .../extensions/ublock-origin/default.nix      | 44 +++++++++++++++++++
 .../extensions/ublock/default.nix             | 44 -------------------
 3 files changed, 45 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/misc/chromium-extensions/extensions/ublock-origin/default.nix
 delete mode 100644 pkgs/misc/chromium-extensions/extensions/ublock/default.nix

diff --git a/pkgs/misc/chromium-extensions/default.nix b/pkgs/misc/chromium-extensions/default.nix
index d0be2d07ccda..d0e028037cb0 100644
--- a/pkgs/misc/chromium-extensions/default.nix
+++ b/pkgs/misc/chromium-extensions/default.nix
@@ -6,5 +6,5 @@ in {
 
   https-everywhere = pkgs.callPackage ./extensions/https-everywhere { inherit buildChromiumExtension; };
 
-  ublock = pkgs.callPackage ./extensions/ublock { inherit buildChromiumExtension; };
+  ublock-origin = pkgs.callPackage ./extensions/ublock-origin { inherit buildChromiumExtension; };
 }
diff --git a/pkgs/misc/chromium-extensions/extensions/ublock-origin/default.nix b/pkgs/misc/chromium-extensions/extensions/ublock-origin/default.nix
new file mode 100644
index 000000000000..5b0014781133
--- /dev/null
+++ b/pkgs/misc/chromium-extensions/extensions/ublock-origin/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, pkgs, buildChromiumExtension, fetchFromGitHub }:
+with stdenv.lib;
+let
+  uassets = import ../../libs/uassets { inherit stdenv fetchFromGitHub; };
+in
+buildChromiumExtension rec {
+  pname = "ublock-origin";
+  version = "1.29.2";
+
+  src = fetchFromGitHub {
+    owner = "gorhill";
+    repo = "uBlock";
+    rev = version;
+    sha256 = "1z38084inkphlq3y7fkqj9gdk3xa5yj9amhqhm3saqvfrzkngzcs";
+  };
+
+  buildInputs = [
+    pkgs.bash
+    pkgs.python
+    uassets
+  ];
+
+  patchPhase = ''
+    # Fail build phase on any script failure.
+    sed -i 's/^bash/bash -e -o pipefail/g' ./tools/*.sh
+    # Patch in static assets from separate package.
+    substituteInPlace ./tools/make-assets.sh --replace ../uAssets ${uassets}
+  '';
+
+  buildPhase = ''
+    ${pkgs.bash}/bin/bash -e -o pipefail ./tools/make-chromium.sh
+  '';
+
+  preInstall = ''
+    cd dist/build/uBlock0.chromium
+  '';
+
+  meta = {
+    description = "An efficient blocker add-on for various browsers";
+    homepage = "https://github.com/gorhill/uBlock";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ ryneeverett ];
+  };
+}
diff --git a/pkgs/misc/chromium-extensions/extensions/ublock/default.nix b/pkgs/misc/chromium-extensions/extensions/ublock/default.nix
deleted file mode 100644
index 19fda7537f42..000000000000
--- a/pkgs/misc/chromium-extensions/extensions/ublock/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ stdenv, pkgs, buildChromiumExtension, fetchFromGitHub }:
-with stdenv.lib;
-let
-  uassets = import ../../libs/uassets { inherit stdenv fetchFromGitHub; };
-in
-buildChromiumExtension rec {
-  pname = "ublock";
-  version = "1.29.2";
-
-  src = fetchFromGitHub {
-    owner = "gorhill";
-    repo = "uBlock";
-    rev = version;
-    sha256 = "1z38084inkphlq3y7fkqj9gdk3xa5yj9amhqhm3saqvfrzkngzcs";
-  };
-
-  buildInputs = [
-    pkgs.bash
-    pkgs.python
-    uassets
-  ];
-
-  patchPhase = ''
-    # Fail build phase on any script failure.
-    sed -i 's/^bash/bash -e -o pipefail/g' ./tools/*.sh
-    # Patch in static assets from separate package.
-    substituteInPlace ./tools/make-assets.sh --replace ../uAssets ${uassets}
-  '';
-
-  buildPhase = ''
-    ${pkgs.bash}/bin/bash -e -o pipefail ./tools/make-chromium.sh
-  '';
-
-  preInstall = ''
-    cd dist/build/uBlock0.chromium
-  '';
-
-  meta = {
-    description = "An efficient blocker add-on for various browsers";
-    homepage = "https://github.com/gorhill/uBlock";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ ryneeverett ];
-  };
-}
