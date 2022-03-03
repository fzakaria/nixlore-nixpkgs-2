From: "Mazurel" <mateusz.mazur@e.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mujoco: init at 2.1.1
Date: Thu, 03 Mar 2022 20:53:50 +0000
Message-ID: <162670.patch.151b42ee0a68@nixpkgs.nixlore.dev>
In-Reply-To: <162670@nixpkgs.nixlore.dev>
References: <162670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162670/commits/151b42ee0a685a71372db04408010b0a16ed00ed
X-GitHub-Login: Mazurel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mujoco/default.nix | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/libraries/mujoco/default.nix

diff --git a/pkgs/development/libraries/mujoco/default.nix b/pkgs/development/libraries/mujoco/default.nix
new file mode 100644
index 000000000000..d27a6cf4dd50
--- /dev/null
+++ b/pkgs/development/libraries/mujoco/default.nix
@@ -0,0 +1,63 @@
+{ fetchurl
+, stdenv
+, lib
+, libGLU
+, mesa
+, libX11
+, mesa_drivers
+, autoPatchelfHook
+}:
+let
+  # TODO: Maybe Darwin could be supported
+  tags = {
+    "x86_64-linux" = {
+      arch = "linux-x86_64";
+      sha256 = "d422720fc53f161992b264847d6173eabbe3a3710aa0045d68738ee942f3246e";
+    };
+    "aarch64-linux" = {
+      arch = "linux-aarch64";
+      sha256 = "83949d7d159b3b958153efcd62d3c7c9b160917b37a19cacda95c2cb1f0dda19";
+    };
+  };
+
+  download = tags.${stdenv.system} or (builtins.abort "${stdenv.system} is currently unsupported !");
+in
+stdenv.mkDerivation rec {
+  pname = "mujoco";
+  version = "2.1.1";
+
+  src = fetchurl {
+    inherit (download) sha256;
+    url = "https://github.com/deepmind/mujoco/releases/download/${version}/mujoco-${version}-${download.arch}.tar.gz";
+  };
+
+  noBuildPhase = true;
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r ./* $out/
+  '';
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  # Techincally `libOSMesa.so.6` is not satsified, but it seems to work anyway
+  autoPatchelfIgnoreMissingDeps = true;
+
+  buildInputs = [
+    libGLU.dev
+    mesa
+    libX11
+    mesa_drivers.osmesa
+  ];
+
+  meta = {
+    description = "Multi-Joint dynamics with Contact. A general purpose physics simulator.";
+    longDescription = ''
+      MuJoCo is a physics engine that aims to facilitate research and development in robotics, biomechanics, graphics and animation, and other areas where fast and accurate simulation is needed
+    '';
+    homepage = "https://mujoco.org/";
+    maintainers = [ lib.maintainers.mazurel ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    license = with lib.licenses; [ asl20 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7628217ef7e6..baf7e53bb40e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1176,6 +1176,8 @@ with pkgs;
 
   mrxvt = callPackage ../applications/terminal-emulators/mrxvt { };
 
+  mujoco = callPackage ../development/libraries/mujoco { };
+
   nimmm = callPackage ../applications/terminal-emulators/nimmm { };
 
   roxterm = callPackage ../applications/terminal-emulators/roxterm { };
