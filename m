From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.adv_cmds: build pkill
Date: Sun, 10 Oct 2021 05:49:41 +0000
Message-ID: <141159.patch.0988d7dc3004@nixpkgs.nixlore.dev>
In-Reply-To: <141159@nixpkgs.nixlore.dev>
References: <141159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141159/commits/0988d7dc30042dd18ce7e77c0b87b557f67c91da
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../adv_cmds/default.nix                      | 30 ++++++++++++-------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix
index 6e659df4d620..d27da57ee49d 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix
@@ -1,4 +1,20 @@
-{ lib, appleDerivation, xcbuild, ncurses, libutil }:
+{ lib, appleDerivation, xcbuild, ncurses, libutil, apple_sdk, fetchFromGitHub, runCommandNoCC }:
+
+let
+  OSXPrivateSDK = fetchFromGitHub {
+    owner = "samdmarshall";
+    repo = "OSXPrivateSDK";
+    rev = "f4d52b60e86b496abfaffa119a7d299562d99783";
+    sha256 = "sha256-EP9h3PngIw2uxAWXgh1/YHHDg28PyQ51FHPf7glCYC8=";
+  };
+  libsysmon = runCommandNoCC "sdk" {
+    inherit OSXPrivateSDK;
+  } ''
+    install -Dm644 $OSXPrivateSDK/PrivateSDK10.10.sparse.sdk/usr/include/sysmon.h "$out"/include/sysmon.h
+    mkdir -p "$out"/lib
+    ln -s /usr/lib/libsysmon.dylib "$out"/lib/libsysmon.dylib
+  '';
+in
 
 appleDerivation {
   # We can't just run the root build, because https://github.com/facebook/xcbuild/issues/264
@@ -8,17 +24,11 @@ appleDerivation {
       --replace '/usr/lib/libtermcap.dylib' 'libncurses.dylib'
   '';
 
-  # pkill requires special private headers that are unavailable in
-  # NixPkgs. These ones are needed:
-  #  - xpc/xpxc.h
-  #  - os/base_private.h
-  #  - _simple.h
-  # We disable it here for now. TODO: build pkill inside adv_cmds
   buildPhase = ''
     targets=$(xcodebuild -list \
                 | awk '/Targets:/{p=1;print;next} p&&/^\s*$/{p=0};p' \
                 | tail -n +2 | sed 's/^[ \t]*//' \
-                | grep -v -e Desktop -e Embedded -e mklocale -e pkill -e pgrep -e colldef)
+                | grep -v -e Desktop -e Embedded -e mklocale -e colldef)
 
     for i in $targets; do
       xcodebuild SYMROOT=$PWD/Products OBJROOT=$PWD/Intermediates -target $i
@@ -37,12 +47,12 @@ appleDerivation {
     install fingerd/finger.plist $out/System/Library/LaunchDaemons
 
     # from variant_links.sh
-    # ln -s $out/bin/pkill $out/bin/pgrep
+    ln -s $out/bin/pkill $out/bin/pgrep
     # ln -s $out/share/man/man1/pkill.1 $out/share/man/man1/pgrep.1
   '';
 
   nativeBuildInputs = [ xcbuild ];
-  buildInputs = [ ncurses libutil ];
+  buildInputs = [ ncurses libutil apple_sdk.libs.xpc libsysmon ];
 
   meta = {
     platforms = lib.platforms.darwin;
