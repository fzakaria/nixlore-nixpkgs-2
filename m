From: "Lucas Ransan" <lucas@ransan.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] {re3,reVC,reLCS}: init at unstable-2021-09-??
Date: Tue, 13 Jul 2021 11:27:29 +0000
Message-ID: <130089.patch.e01a2737cb04@nixpkgs.nixlore.dev>
In-Reply-To: <130089@nixpkgs.nixlore.dev>
References: <130089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130089/commits/e01a2737cb04b8f585d0fa65768e1b593fbdf6c0
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/re3/base.nix         | 68 +++++++++++++++++++++++++++++++++
 pkgs/games/re3/default.nix      | 42 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix | 32 ++++++++++++++++
 3 files changed, 142 insertions(+)
 create mode 100644 pkgs/games/re3/base.nix
 create mode 100644 pkgs/games/re3/default.nix

diff --git a/pkgs/games/re3/base.nix b/pkgs/games/re3/base.nix
new file mode 100644
index 000000000000..3a4d44b018a2
--- /dev/null
+++ b/pkgs/games/re3/base.nix
@@ -0,0 +1,68 @@
+{ pname, version, src
+, stdenv
+, lib
+, cmake
+, pkg-config
+, openal
+, glew
+, glfw
+, mpg123
+, librw
+, waylandSupport ? false, xorg
+, withLibsndfile ? true, libsndfile
+, withOpus ? false, opusfile, libogg
+}:
+
+let
+  project = lib.toUpper pname;
+
+in stdenv.mkDerivation rec {
+  inherit pname version src;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    openal
+    glew
+    glfw
+    mpg123
+    librw
+  ] ++ lib.optionals (!waylandSupport && !stdenv.isDarwin) (with xorg; [
+    libX11
+    libXrandr
+  ]) ++ lib.optional withLibsndfile libsndfile
+  ++ lib.optionals withOpus [
+    opusfile
+    libogg
+  ];
+
+  cmakeFlags = [
+    "-D${project}_VENDORED_LIBRW=OFF"
+    "-D${project}_INSTALL=ON"
+  ] ++ lib.optional withLibsndfile "-D${project}_WITH_LIBSNDFILE=ON"
+  ++ lib.optional withOpus "-D${project}_WITH_OPUS=ON";
+
+  postPatch = ''
+    sed -i 's,DESTINATION ".",DESTINATION "share/games/${pname}/gamefiles",' CMakeLists.txt
+    sed -i 's,DESTINATION ".",DESTINATION "bin",' src/CMakeLists.txt
+  '' + lib.optionalString waylandSupport ''
+    sed -i '/#define GET_KEYBOARD_INPUT_FROM_X11/d' src/skel/glfw/glfw.cpp
+  '' + lib.optionalString (!waylandSupport && !stdenv.isDarwin) ''
+    cat << EOF >> src/CMakeLists.txt
+      find_package(X11 REQUIRED)
+      target_include_directories(\''${EXECUTABLE} PRIVATE \''${X11_INCLUDE_DIR})
+      target_link_libraries(\''${EXECUTABLE} PRIVATE \''${X11_LIBRARIES})
+    EOF
+  '';
+
+  meta = with lib; {
+    description = "An open-source project reverse-engineering Grand Theft Auto";
+    homepage = "https://github.com/GTAmodding/re3";
+    license = licenses.free;
+    maintainers = with maintainers; [ luc65r ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/games/re3/default.nix b/pkgs/games/re3/default.nix
new file mode 100644
index 000000000000..2a7938d34f57
--- /dev/null
+++ b/pkgs/games/re3/default.nix
@@ -0,0 +1,42 @@
+{ branch ? "master"
+, callPackage
+, fetchFromGitHub
+}:
+
+{
+  master = callPackage ./base.nix {
+    pname = "re3";
+    version = "unstable-2021-09-03";
+
+    src = fetchFromGitHub {
+      owner = "GTAmodding";
+      repo = "re3";
+      rev = "3233ffe1c4b99e8efb4c41c6794b4fce880cf503";
+      sha256 = "XJM4eDT9R9dDCTDHDjLQxrW+rXhlnAQxP40rn6ycNF4=";
+    };
+  };
+
+  miami = callPackage ./base.nix {
+    pname = "reVC";
+    version = "unstable-2021-09-02";
+
+    src = fetchFromGitHub {
+      owner = "GTAmodding";
+      repo = "re3";
+      rev = "a16fcd8d6a79e433c1c6e73d540f1bbe27e14164";
+      sha256 = "+C8EAdfsvM4e7C8A08UlNXYDuMgkiMGo7xXL9iwSmO8=";
+    };
+  };
+
+  lcs = callPackage ./base.nix {
+    pname = "reLCS";
+    version = "unstable-2021-09-02";
+
+    src = fetchFromGitHub {
+      owner = "GTAmodding";
+      repo = "re3";
+      rev = "33abd1b4e7a7b19e2d09c796c481c3325c1e2902";
+      sha256 = "nQDlJg92rxo/t3QPFUZj8/qmaLRr5z9MTAsAhHKNPys=";
+    };
+  };
+}.${branch}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0f9f5f7eec6..9c5d67f98ebd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14483,6 +14483,38 @@ with pkgs;
   ran = callPackage ../servers/http/ran { };
 
   librw = callPackage ../development/libraries/librw { };
+  librw-wayland = librw.override {
+    glfw = glfw-wayland;
+  };
+
+  re3 = import ../games/re3 {
+    inherit (pkgs) callPackage fetchFromGitHub;
+  };
+  re3-wayland = re3.override {
+    waylandSupport = true;
+    librw = librw-wayland;
+    glfw = glfw-wayland;
+  };
+
+  revc = import ../games/re3 {
+    branch = "miami";
+    inherit (pkgs) callPackage fetchFromGitHub;
+  };
+  revc-wayland = revc.override {
+    waylandSupport = true;
+    librw = librw-wayland;
+    glfw = glfw-wayland;
+  };
+
+  relcs = import ../games/re3 {
+    branch = "lcs";
+    inherit (pkgs) callPackage fetchFromGitHub;
+  };
+  relcs-wayland = relcs.override {
+    waylandSupport = true;
+    librw = librw-wayland;
+    glfw = glfw-wayland;
+  };
 
   retry = callPackage ../tools/system/retry { };
 
