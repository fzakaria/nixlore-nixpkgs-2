From: "fps" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] blop-plugins: init at 0.2.8
Date: Thu, 30 Dec 2021 22:37:46 +0000
Message-ID: <152820.patch.aba3275f8a4c@nixpkgs.nixlore.dev>
In-Reply-To: <152820@nixpkgs.nixlore.dev>
References: <152820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152820/commits/aba3275f8a4cb8211f97c96b35b151061729f740
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/blop-plugins/default.nix            | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/audio/blop-plugins/default.nix

diff --git a/pkgs/applications/audio/blop-plugins/default.nix b/pkgs/applications/audio/blop-plugins/default.nix
new file mode 100644
index 000000000000..6496813812a7
--- /dev/null
+++ b/pkgs/applications/audio/blop-plugins/default.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchurl, ladspa-sdk, pkgs, ... }:
+
+stdenv.mkDerivation rec {
+  pname = "blop-plugins";
+  version = "0.2.8";
+
+  src = fetchurl {
+    url = "http://prdownloads.sourceforge.net/blop/blop-${version}.tar.gz?download";
+    sha256 = "sha256-focTT6xCjSw6REIxGeJz0YnvCO419Ic9fYjWRhCvPgo=";
+  };
+
+  buildInputs = [ ladspa-sdk ];
+
+  configureFlags = [
+    "--with-ladspa-plugin-dir=$(out)/lib/ladspa"
+    "--with-ladspa-prefix=${ladspa-sdk}"
+  ];
+
+  meta = with lib; {
+    description = "BLOP LADSPA plugins";
+    longDescription = ''
+        BLOP comprises a set of LADSPA plugins that generate bandlimited sawtooth, square,
+        variable pulse and slope-variable triangle waves, principally for use with one of
+        the many modular software synthesisers available. They are wavetable based, and
+        are designed to produce output with harmonic content as high as possible over a
+        wide pitch range. Additionally, there are a few extra plugins to assist in
+        building synthesis networks.
+    '';
+    homepage = "http://blop.sourceforge.net/index.html";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.fps ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f55236979167..b0d8f9922d7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28799,6 +28799,8 @@ with pkgs;
 
   tap-plugins = callPackage ../applications/audio/tap-plugins { };
 
+  blop-plugins = callPackage ../applications/audio/blop-plugins { };
+
   taskjuggler = callPackage ../applications/misc/taskjuggler { };
 
   tabula = callPackage ../applications/misc/tabula { };
