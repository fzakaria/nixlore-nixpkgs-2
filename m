From: "Ken Matsui" <26405363+ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glob-cpp: init at 0.0.1
Date: Sat, 17 Dec 2022 05:17:46 +0000
Message-ID: <206482.patch.66c485bf1603@nixpkgs.nixlore.dev>
In-Reply-To: <206482@nixpkgs.nixlore.dev>
References: <206482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206482/commits/66c485bf16033f77030f244fd4f8e0f7320d0464
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/glob-cpp/default.nix            | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/libraries/glob-cpp/default.nix

diff --git a/pkgs/development/libraries/glob-cpp/default.nix b/pkgs/development/libraries/glob-cpp/default.nix
new file mode 100644
index 000000000000..5efbc3329772
--- /dev/null
+++ b/pkgs/development/libraries/glob-cpp/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, cpm-cmake
+, package-project-cmake
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "glob-cpp";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "p-ranav";
+    repo = "glob";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-2y+a7YFBiYX8wbwCCWw1Cm+SFoXGB3ZxLPi/QdZhcdw=";
+  };
+
+  preConfigure = ''
+    mkdir -p ${placeholder "out"}/share/cpm
+    cp ${cpm-cmake}/share/cpm/CPM.cmake ${placeholder "out"}/share/cpm/CPM_0.27.2.cmake
+  '';
+
+  cmakeFlags = [
+    "-Hall"
+    "-DCPM_SOURCE_CACHE=${placeholder "out"}/share"
+    "-DFETCHCONTENT_SOURCE_DIR_PACKAGEPROJECT.CMAKE=${package-project-cmake.src}"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+  buildInputs = [
+    package-project-cmake
+  ];
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    ./build/standalone/glob -r -i "**/*.hpp"
+
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/p-ranav/glob";
+    description = "Glob for C++17";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ken-matsui ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 357e0816cce7..f03e40cce673 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17305,6 +17305,8 @@ with pkgs;
 
   github-release = callPackage ../development/tools/github/github-release { };
 
+  glob-cpp = callPackage ../development/libraries/glob-cpp { };
+
   global = callPackage ../development/tools/misc/global { };
 
   gnatcoll-db2ada = callPackage ../development/libraries/ada/gnatcoll/db.nix {
