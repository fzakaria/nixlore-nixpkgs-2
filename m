From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] chromium-extensions.ublock: init at 1.29.2
Date: Mon, 14 Sep 2020 22:51:06 +0000
Message-ID: <98014.patch.b4ed7624a09c@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014/commits/b4ed7624a09c528bc7623c31758a66b3dadec65d
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/chromium-extensions/default.nix     |  1 +
 .../extensions/ublock/default.nix             | 44 +++++++++++++++++++
 .../libs/uassets/default.nix                  | 25 +++++++++++
 3 files changed, 70 insertions(+)
 create mode 100644 pkgs/misc/chromium-extensions/extensions/ublock/default.nix
 create mode 100644 pkgs/misc/chromium-extensions/libs/uassets/default.nix

diff --git a/pkgs/misc/chromium-extensions/default.nix b/pkgs/misc/chromium-extensions/default.nix
index edcb500b4b28..4b78f2ac018f 100644
--- a/pkgs/misc/chromium-extensions/default.nix
+++ b/pkgs/misc/chromium-extensions/default.nix
@@ -2,4 +2,5 @@
 let
   inherit (import ./build-chromium-extension.nix { inherit stdenv pkgs; }) buildChromiumExtension;
 in {
+  ublock = pkgs.callPackage ./extensions/ublock { inherit buildChromiumExtension; };
 }
diff --git a/pkgs/misc/chromium-extensions/extensions/ublock/default.nix b/pkgs/misc/chromium-extensions/extensions/ublock/default.nix
new file mode 100644
index 000000000000..19fda7537f42
--- /dev/null
+++ b/pkgs/misc/chromium-extensions/extensions/ublock/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, pkgs, buildChromiumExtension, fetchFromGitHub }:
+with stdenv.lib;
+let
+  uassets = import ../../libs/uassets { inherit stdenv fetchFromGitHub; };
+in
+buildChromiumExtension rec {
+  pname = "ublock";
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
diff --git a/pkgs/misc/chromium-extensions/libs/uassets/default.nix b/pkgs/misc/chromium-extensions/libs/uassets/default.nix
new file mode 100644
index 000000000000..adea2739c343
--- /dev/null
+++ b/pkgs/misc/chromium-extensions/libs/uassets/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub }:
+with stdenv.lib;
+
+stdenv.mkDerivation {
+  pname = "uassets";
+  version = "git-2020-09-14";
+
+  src = fetchFromGitHub {
+    owner = "uBlockOrigin";
+    repo = "uAssets";
+    rev = "c8b9400997e1ad4628ca4a4c8c9b4a43d9d4ea42";
+    sha256 = "1ll9dgn7rbsiq2ingyd801pgid4rjs97rs4h5lp4hnzmwjp9xiql";
+  };
+
+  installPhase = ''
+    cp -r . $out
+  '';
+
+  meta = {
+    description = "Resources for uBlock Origin, uMatrix: static filter lists, ready-to-use rulesets, etc";
+    homepage = "https://github.com/uBlockOrigin/uAssets";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ ryneeverett ];
+  };
+}
