From: "Sarah" <cid+git@cid-chan.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vapoursynth: add to pythonPackages
Date: Wed, 01 Jun 2022 16:04:14 +0000
Message-ID: <175770.patch.b42a145b748a@nixpkgs.nixlore.dev>
In-Reply-To: <175770@nixpkgs.nixlore.dev>
References: <175770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175770/commits/b42a145b748a4a85cf7e52f78df0e9b609a77bdc
X-GitHub-Login: cid-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows it to be used in CI contexts.
---
 .../python-modules/vapoursynth/default.nix    | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/vapoursynth/default.nix

diff --git a/pkgs/development/python-modules/vapoursynth/default.nix b/pkgs/development/python-modules/vapoursynth/default.nix
new file mode 100644
index 000000000000..30c85cdc9c51
--- /dev/null
+++ b/pkgs/development/python-modules/vapoursynth/default.nix
@@ -0,0 +1,20 @@
+{ vapoursynth, cython, buildPythonPackage, python }:
+
+buildPythonPackage {
+  pname = "vapoursynth";
+
+  inherit (vapoursynth) src version;
+  nativeBuildInputs = [
+    cython
+  ];
+  buildInputs = [
+    vapoursynth
+  ];
+
+  checkPhase = ''
+    ${python.interpreter} -m unittest discover -s $src/test -p "*test.py"
+  '';
+
+  inherit (vapoursynth) meta;
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 924884839151..11a2b7f578e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10882,6 +10882,10 @@ in {
 
   vallox-websocket-api = callPackage ../development/python-modules/vallox-websocket-api { };
 
+  vapoursynth = callPackage ../development/python-modules/vapoursynth {
+    inherit (pkgs) vapoursynth;
+  };
+
   variants = callPackage ../development/python-modules/variants { };
 
   varint = callPackage ../development/python-modules/varint { };
