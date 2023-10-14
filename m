From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/32] mediapipe
Date: Sat, 14 Oct 2023 00:13:56 +0000
Message-ID: <260968.patch.e567a91c39da@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/e567a91c39dac33ad9f2a7a1a597464e11ef008d
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mediapipe/default.nix      | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/mediapipe/default.nix

diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
new file mode 100644
index 000000000000..886707136668
--- /dev/null
+++ b/pkgs/development/python-modules/mediapipe/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, fetchurl
+, buildPythonPackage
+, protobuf
+, numpy
+, opencv4
+, attrs
+, matplotlib
+, autoPatchelfHook
+}:
+
+buildPythonPackage {
+  pname = "mediapipe";
+  version = "0.10.7";
+  format = "wheel";
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/52/92/a2b0f9a943ebee88aa9dab040535ea05908ec102b8052b28c645cf0ac25b/mediapipe-0.10.7-cp310-cp310-manylinux_2_17_x86_64.manylinux2014_x86_64.whl";
+    sha256 = "sha256-88kAkpxRn4Pj+Ib95WNj+53P36gHjpFt5rXlaX4bpco=";
+  };
+
+  propagatedBuildInputs = [ protobuf numpy opencv4 matplotlib attrs ];
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  pythonImportsCheck = [ "mediapipe" ];
+
+  meta = with lib; {
+    description = "Cross-platform, customizable ML solutions for live and streaming media";
+    homepage = "https://github.com/google/mediapipe/releases/tag/v0.10.7";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dc3f1a743d78..79137a80105d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6771,6 +6771,8 @@ self: super: with self; {
 
   mediafile = callPackage ../development/python-modules/mediafile { };
 
+  mediapipe = callPackage ../development/python-modules/mediapipe { };
+
   mediapy = callPackage ../development/python-modules/mediapy { };
 
   meeko = callPackage ../development/python-modules/meeko { };
