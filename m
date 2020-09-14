From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] chromium-extensions.https-everywhere: init at 2020.8.13
Date: Mon, 14 Sep 2020 22:51:07 +0000
Message-ID: <98014.patch.1b9f8598b602@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014/commits/1b9f8598b602effd758b817e2c08ea9908e5081f
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/chromium-extensions/default.nix     |  2 +
 .../extensions/https-everywhere/default.nix   | 40 +++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/misc/chromium-extensions/extensions/https-everywhere/default.nix

diff --git a/pkgs/misc/chromium-extensions/default.nix b/pkgs/misc/chromium-extensions/default.nix
index 4b78f2ac018f..f3831465dbd6 100644
--- a/pkgs/misc/chromium-extensions/default.nix
+++ b/pkgs/misc/chromium-extensions/default.nix
@@ -2,5 +2,7 @@
 let
   inherit (import ./build-chromium-extension.nix { inherit stdenv pkgs; }) buildChromiumExtension;
 in {
+  https-everywhere = pkgs.callPackage ./extensions/https-everywhere { inherit buildChromiumExtension; };
+
   ublock = pkgs.callPackage ./extensions/ublock { inherit buildChromiumExtension; };
 }
diff --git a/pkgs/misc/chromium-extensions/extensions/https-everywhere/default.nix b/pkgs/misc/chromium-extensions/extensions/https-everywhere/default.nix
new file mode 100644
index 000000000000..99be0ffaa855
--- /dev/null
+++ b/pkgs/misc/chromium-extensions/extensions/https-everywhere/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, pkgs, buildChromiumExtension }:
+with stdenv.lib;
+buildChromiumExtension rec {
+  pname = "https-everywhere";
+  version = "2020.8.13";
+
+  src = pkgs.fetchgit {
+    url = "https://github.com/EFForg/https-everywhere.git";
+    rev = version;
+    sha256 = "0l0xi2ywb9jf3sqjh6d581lh6rpiim018jj8bkwcx2xyidsl309m";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [
+    pkgs.bash
+    pkgs.getopt
+    pkgs.python36
+  ];
+
+  patchPhase = ''
+    # Skip building unneeded artifacts which would require further dependencies or patching.
+    sed -i '/$BROWSER/d; /$crx_cws/d; /$crx_eff/d; /$zip/d' ./make.sh
+  '';
+
+  buildPhase = ''
+    export HOME=$(mktemp -d)
+    ${pkgs.bash}/bin/bash -e -o pipefail ./make.sh
+  '';
+
+  preInstall = ''
+    cd pkg/crx-eff
+  '';
+
+  meta = {
+    description = "A browser extension that encrypts your communications with many websites that offer HTTPS but still allow unencrypted connections";
+    homepage = "https://github.com/EFForg/https-everywhere";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ ryneeverett ];
+  };
+}
