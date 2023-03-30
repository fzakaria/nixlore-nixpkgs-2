From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brscan5: 1.2.9-0 -> 1.2.11-0
Date: Thu, 30 Mar 2023 00:50:28 +0000
Message-ID: <223825.patch.afcafe9253b8@nixpkgs.nixlore.dev>
In-Reply-To: <223825@nixpkgs.nixlore.dev>
References: <223825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223825/commits/afcafe9253b8bd409b0f592f778358e71c38706f
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add patch to remove deprecated (and now unsupported) udev key from rules.
---
 .../graphics/sane/backends/brscan5/default.nix         |  8 +++++---
 .../sane/backends/brscan5/remove-old-udev-key.patch    | 10 ++++++++++
 2 files changed, 15 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/graphics/sane/backends/brscan5/remove-old-udev-key.patch

diff --git a/pkgs/applications/graphics/sane/backends/brscan5/default.nix b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
index 59daa9eb09ab..fc0ee9cd9de3 100644
--- a/pkgs/applications/graphics/sane/backends/brscan5/default.nix
+++ b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
@@ -10,15 +10,15 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "brscan5";
-  version = "1.2.9-0";
+  version = "1.2.11-0";
   src = {
     "i686-linux" = fetchurl {
       url = "https://download.brother.com/welcome/dlf104034/${pname}-${version}.i386.deb";
-      sha256 = "ac23c9a435818955e7882ab06380adf346203ff4e45f384b40e84b8b29642f07";
+      hash = "sha256-j+vKC0fwnVVa/gPYcwdowMlCy2nv0DWG9zyNGT+bESM=";
     };
     "x86_64-linux" = fetchurl {
       url = "https://download.brother.com/welcome/dlf104033/${pname}-${version}.amd64.deb";
-      sha256 = "4ec23ff4b457323ae778e871a0f1abcc1848ea105af17850b57f7dcaddcfd96d";
+      hash = "sha256-wNPaTdowVbZysATiDl0CfihuFuuwvJNInJaiZsvBo78=";
     };
   }."${system}" or (throw "Unsupported system: ${system}");
 
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ libusb1 avahi-compat stdenv.cc.cc glib ];
   dontBuild = true;
 
+  patches = [ ./remove-old-udev-key.patch ];
+
   postPatch =
     let
       patchOffsetBytes =
diff --git a/pkgs/applications/graphics/sane/backends/brscan5/remove-old-udev-key.patch b/pkgs/applications/graphics/sane/backends/brscan5/remove-old-udev-key.patch
new file mode 100644
index 000000000000..5cec1ac0e9e8
--- /dev/null
+++ b/pkgs/applications/graphics/sane/backends/brscan5/remove-old-udev-key.patch
@@ -0,0 +1,10 @@
+--- a/opt/brother/scanner/brscan5/udev-rules/NN-brother-mfp-brscan5-1.0.2-2.rules
++++ b/opt/brother/scanner/brscan5/udev-rules/NN-brother-mfp-brscan5-1.0.2-2.rules
+@@ -14,7 +14,6 @@
+ LABEL="brother_mfp_udev_1"
+
+
+-SYSFS{idVendor}=="04f9", GOTO="brother_mfp_udev_2"
+ ATTRS{idVendor}=="04f9", GOTO="brother_mfp_udev_2"
+ GOTO="brother_mfp_end"
+ LABEL="brother_mfp_udev_2"
