From: "Pooya Moradi" <pvonmoradi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] cc-tool: move the directory to pkgs/development/embedded/
Date: Thu, 12 Aug 2021 19:02:37 +0000
Message-ID: <133653.patch.832cdd2850ed@nixpkgs.nixlore.dev>
In-Reply-To: <133653@nixpkgs.nixlore.dev>
References: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653/commits/832cdd2850ed1d646f681655d8db87123f6f656a
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/cc-tool/default.nix | 42 +++++++++++++++++++
 .../tools/misc/cc-tool/default.nix            | 42 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 43 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/development/embedded/cc-tool/default.nix
 delete mode 100644 pkgs/development/tools/misc/cc-tool/default.nix

diff --git a/pkgs/development/embedded/cc-tool/default.nix b/pkgs/development/embedded/cc-tool/default.nix
new file mode 100644
index 000000000000..e2a511a0e328
--- /dev/null
+++ b/pkgs/development/embedded/cc-tool/default.nix
@@ -0,0 +1,42 @@
+{ lib, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, boost
+, libusb1
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cc-tool";
+  version = "unstable-2020-05-19";
+
+  src = fetchFromGitHub {
+    owner = "dashesy";
+    repo = pname;
+    rev = "19e707eafaaddee8b996ad27a9f3e1aafcb900d2";
+    hash = "sha256:1f78j498fdd36xbci57jkgh25gq14g3b6xmp76imdpar0jkpyljv";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [ boost libusb1 ];
+
+  postPatch = ''
+    substituteInPlace udev/90-cc-debugger.rules \
+      --replace 'MODE="0666"' 'MODE="0660", GROUP="plugdev", TAG+="uaccess"'
+  '';
+
+  postInstall = ''
+    install -D udev/90-cc-debugger.rules $out/lib/udev/rules.d/90-cc-debugger.rules
+  '';
+
+  meta = with lib; {
+    description = "Command line tool for the Texas Instruments CC Debugger";
+    longDescription = ''
+      cc-tool provides support for Texas Instruments CC Debugger
+    '';
+    homepage = "https://github.com/dashesy/cc-tool";
+    license = licenses.gpl2;
+    platforms = with platforms; linux ++ darwin;
+    maintainers = [ maintainers.CRTified ];
+  };
+}
diff --git a/pkgs/development/tools/misc/cc-tool/default.nix b/pkgs/development/tools/misc/cc-tool/default.nix
deleted file mode 100644
index e2a511a0e328..000000000000
--- a/pkgs/development/tools/misc/cc-tool/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, boost
-, libusb1
-, pkg-config
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cc-tool";
-  version = "unstable-2020-05-19";
-
-  src = fetchFromGitHub {
-    owner = "dashesy";
-    repo = pname;
-    rev = "19e707eafaaddee8b996ad27a9f3e1aafcb900d2";
-    hash = "sha256:1f78j498fdd36xbci57jkgh25gq14g3b6xmp76imdpar0jkpyljv";
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-  buildInputs = [ boost libusb1 ];
-
-  postPatch = ''
-    substituteInPlace udev/90-cc-debugger.rules \
-      --replace 'MODE="0666"' 'MODE="0660", GROUP="plugdev", TAG+="uaccess"'
-  '';
-
-  postInstall = ''
-    install -D udev/90-cc-debugger.rules $out/lib/udev/rules.d/90-cc-debugger.rules
-  '';
-
-  meta = with lib; {
-    description = "Command line tool for the Texas Instruments CC Debugger";
-    longDescription = ''
-      cc-tool provides support for Texas Instruments CC Debugger
-    '';
-    homepage = "https://github.com/dashesy/cc-tool";
-    license = licenses.gpl2;
-    platforms = with platforms; linux ++ darwin;
-    maintainers = [ maintainers.CRTified ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6eaa1b778ac9..fa02513a1807 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13403,7 +13403,7 @@ with pkgs;
 
   cbrowser = callPackage ../development/tools/misc/cbrowser { };
 
-  cc-tool = callPackage ../development/tools/misc/cc-tool { };
+  cc-tool = callPackage ../development/embedded/cc-tool { };
 
   ccache = callPackage ../development/tools/misc/ccache {
     asciidoc = asciidoc-full;
