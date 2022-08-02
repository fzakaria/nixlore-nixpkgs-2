From: "Casey Ransom" <cransom@hubns.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blink1-tool: 2.2.0 -> 2.3.0
Date: Tue, 02 Aug 2022 21:08:07 +0000
Message-ID: <184895.patch.d7c198d34c35@nixpkgs.nixlore.dev>
In-Reply-To: <184895@nixpkgs.nixlore.dev>
References: <184895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184895/commits/d7c198d34c35578fcc54dcd57f403a7eb6579219
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include udev rules in the output, fix darwin support.
---
 pkgs/tools/misc/blink1-tool/default.nix | 40 ++++++++++++++++++-------
 1 file changed, 29 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/misc/blink1-tool/default.nix b/pkgs/tools/misc/blink1-tool/default.nix
index df994593d99b..dcc74a47bbff 100644
--- a/pkgs/tools/misc/blink1-tool/default.nix
+++ b/pkgs/tools/misc/blink1-tool/default.nix
@@ -3,44 +3,62 @@
 , fetchFromGitHub
 , pkg-config
 , libusb1
+, darwin
+, blink1-tool
+, testers
 }:
 
 stdenv.mkDerivation rec {
-  pname = "blink1";
-  version = "2.2.0";
+  pname = "blink1-tool";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "todbot";
     repo = "blink1-tool";
     rev = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-xuCjPSQUQ/KOcdsie/ndecUiEt+t46m4eI33PXJoAAY=";
+    hash = "sha256-gwfz67vza+XoZk+zG3zEo4hW3R1GFrw9FzCzmN1mPkM=";
   };
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace "@git submodule update --init" "true"
+      --replace-fail "CFLAGS += -arch x86_64 -arch arm64" ""
+  '';
+  preInstall = ''
+    mkdir -p $out/lib $out/bin
+  '';
+
+  postInstall = ''
+    mkdir -p $out/lib/udev/rules.d
+    cp 51-blink1.rules $out/lib/udev/rules.d
   '';
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libusb1 ];
+  buildInputs = [ libusb1 ] ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.AppKit;
 
   makeFlags = [
     "GIT_TAG=v${version}"
-    "USBLIB_TYPE=HIDAPI"
-    "HIDAPI_TYPE=LIBUSB"
+    "BLINK1_VERSION=${version}"
   ];
 
   hardeningDisable = [ "format" ];
 
   installFlags = [ "PREFIX=${placeholder "out"}" ];
 
-  meta = with lib; {
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = blink1-tool;
+      };
+    };
+  };
+
+  meta = {
     description = "Command line client for the blink(1) notification light";
     homepage = "https://blink1.thingm.com/";
-    license = with licenses; [ cc-by-sa-40 ];
-    maintainers = with maintainers; [ cransom ];
-    platforms = platforms.linux;
+    license = with lib.licenses; [ cc-by-sa-40 ];
+    maintainers = with lib.maintainers; [ cransom ];
+    platforms = lib.platforms.unix;
     mainProgram = "blink1-tool";
   };
 }
