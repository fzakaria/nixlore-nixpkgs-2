From: "Olivier Richard" <olivier.richard@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add Dear PyGui Python module, an interface toolkit based on Imgui
Date: Mon, 27 Dec 2021 10:38:16 +0000
Message-ID: <152329.patch.8e6760e882e8@nixpkgs.nixlore.dev>
In-Reply-To: <152329@nixpkgs.nixlore.dev>
References: <152329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152329/commits/8e6760e882e8d74350787ea33dca86bbf0812ed8
X-GitHub-Login: augu5te
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dearpygui/default.nix      | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/dearpygui/default.nix

diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
new file mode 100644
index 000000000000..32546c77bd03
--- /dev/null
+++ b/pkgs/development/python-modules/dearpygui/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, stdenv
+, python
+, cmake
+, glfw3
+, libX11
+}:
+
+let
+  # DearPyGui is not synced with last stable Imgui's version.
+  imgui = fetchFromGitHub {
+    owner = "ocornut";
+    repo = "imgui";
+    rev = "1b435ae3e07ca813eb3ef40aaabe7053f5570fae";
+    sha256 = "sha256-4UqRKgwaERUz2GQdEZbGmWOj8tAaP+thSlaOBRt06Ho=";
+  };
+in
+buildPythonPackage rec {
+  pname = "DearPyGui";
+  version = "v1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "hoffstadt";
+    repo = pname;
+    rev = version;
+    sha256 = "asJAHXg3bsP/6uimSIhfVeDzCEXA9F702YpYUYzsyMw=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ glfw3 libX11 ];
+
+  prePatch = ''
+    sed -i "/add_subdirectory(\"Dependencies\")/d" CMakeLists.txt
+    cp -r ${imgui}/* Dependencies/imgui
+  '';
+
+  # CMake needs to be run by setuptools rather than by its hook
+  dontUseCmakeConfigure = true;
+
+  meta = with lib; {
+    description = "Dear PyGui is an easy-to-use, dynamic, GPU-Accelerated, cross-platform graphical user interface toolkit(GUI) for Python. It is “built with” Dear ImGui.";
+    homepage = "https://github.com/hoffstadt/DearPyGui";
+    license = licenses.mit;
+    maintainers = with maintainers; [ augu5te ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d35623b12c50..08d63eb20edf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2016,6 +2016,8 @@ in {
 
   deap = callPackage ../development/python-modules/deap { };
 
+  dearpygui = callPackage ../development/python-modules/dearpygui { };
+  
   debian = callPackage ../development/python-modules/debian { };
 
   debian-inspector = callPackage ../development/python-modules/debian-inspector { };
