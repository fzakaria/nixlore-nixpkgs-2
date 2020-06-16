From: "fps.io" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tap-plugins: init at 1.0.1
Date: Tue, 16 Jun 2020 06:04:26 +0000
Message-ID: <90580.patch.5e0cf323e7cb@nixpkgs.nixlore.dev>
In-Reply-To: <90580@nixpkgs.nixlore.dev>
References: <90580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90580/commits/5e0cf323e7cbf0cab27a861b27bb9d0e1fcba799
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/tap-plugins/default.nix             | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/audio/tap-plugins/default.nix

diff --git a/pkgs/applications/audio/tap-plugins/default.nix b/pkgs/applications/audio/tap-plugins/default.nix
new file mode 100644
index 000000000000..2b04b450deca
--- /dev/null
+++ b/pkgs/applications/audio/tap-plugins/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchurl, ladspa-sdk, pkgs, ... }:
+
+stdenv.mkDerivation rec {
+  pname = "tap-plugins";
+  version = "1.0.1";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "tomszilagyi";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0c6qhyf8smlypc36vmpr42dm3mrzk6pg9cc9r0vx22qbrd5zfpjw";
+  };
+
+  buildInputs = [ ladspa-sdk ];
+
+  preInstall = ''
+    substituteInPlace Makefile --replace /usr/local "$out"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Tom's Audio Processing plugins";
+    longDescription = ''
+      A number of LADSPA plugins including: TAP AutoPanner, TAP Chorus/Flanger, TAP DeEsser,
+      TAP Dynamics (Mono & Stereo), TAP Equalizer and TAP Equalizer/BW, TAP Fractal Doubler, TAP Pink/Fractal Noise,
+      TAP Pitch Shifter, TAP Reflector, TAP Reverberator, TAP Rotary Speaker, TAP Scaling Limiter,
+      TAP Sigmoid Booster, TAP Stereo Echo, TAP Tremolo, TAP TubeWarmth, TAP Vibrato.
+    '';
+    homepage = "http://tap-plugins.sourceforge.net/ladspa.html";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.fps ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b183ed808f06..e60ca8a5f585 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24344,6 +24344,8 @@ in
 
   taskell = haskell.lib.justStaticExecutables haskellPackages.taskell;
 
+  tap-plugins = callPackage ../applications/audio/tap-plugins { };
+
   taskjuggler = callPackage ../applications/misc/taskjuggler { };
 
   tabula = callPackage ../applications/misc/tabula { };
