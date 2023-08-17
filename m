From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixi: init at 0.1.0
Date: Thu, 17 Aug 2023 02:22:15 +0000
Message-ID: <249662.patch.647836d00287@nixpkgs.nixlore.dev>
In-Reply-To: <249662@nixpkgs.nixlore.dev>
References: <249662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249662/commits/647836d002876e58873c8425350b21d526ff689e
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/package-management/pixi/default.nix | 37 +++++++++++++++++++
 pkgs/tools/package-management/pixi/shell.nix  | 20 ++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 3 files changed, 61 insertions(+)
 create mode 100644 pkgs/tools/package-management/pixi/default.nix
 create mode 100644 pkgs/tools/package-management/pixi/shell.nix

diff --git a/pkgs/tools/package-management/pixi/default.nix b/pkgs/tools/package-management/pixi/default.nix
new file mode 100644
index 000000000000..aa87d94c63bb
--- /dev/null
+++ b/pkgs/tools/package-management/pixi/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, openssl
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pixi";
+  version = "v0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "prefix-dev";
+    repo = "pixi";
+    rev = version;
+    hash = "sha256-n1TZLgc3TTUs0F/DSKl3nPLkx8jmzlpp2dFII4u8hLQ=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  cargoHash = "sha256-6uhb38Ofa2QOKn+rp3/gv4mPXrJuyWfiudwgwnJb85s=";
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Package management made easy";
+    homepage = "https://github.com/prefix-dev/pixi";
+    license = licenses.bsd3;
+    maintainers = with lib.maintainers; [ costrouc ];
+  };
+}
diff --git a/pkgs/tools/package-management/pixi/shell.nix b/pkgs/tools/package-management/pixi/shell.nix
new file mode 100644
index 000000000000..a45e2dca65b2
--- /dev/null
+++ b/pkgs/tools/package-management/pixi/shell.nix
@@ -0,0 +1,20 @@
+{ lib
+, stdenv
+, buildFHSEnv
+, xorg
+, libselinux
+, libGL
+, pixi
+, pixiDeps ? [ stdenv.cc xorg.libSM xorg.libICE xorg.libX11 xorg.libXau xorg.libXi xorg.libXrender libselinux libGL ]
+, extraPkgs ? [ ]
+}:
+
+buildFHSEnv {
+  name = "pixi-shell";
+
+  targetPkgs = pkgs: (builtins.concatLists [ [ pixi ] pixiDeps extraPkgs]);
+
+  runScript = "bash -l";
+
+  meta = pixi.meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6b5a8bf8e3f..ffe4fc1043ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8865,6 +8865,10 @@ with pkgs;
 
   pigz = callPackage ../tools/compression/pigz { };
 
+  pixi = callPackage ../tools/package-management/pixi { };
+
+  pixi-shell = callPackage ../tools/package-management/pixi/shell.nix { };
+
   pixz = callPackage ../tools/compression/pixz { };
 
   plog = callPackage ../development/libraries/plog {};
