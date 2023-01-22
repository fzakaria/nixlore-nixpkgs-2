From: "serge-sans-paille" <serge.guelton@telecom-bretagne.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xeus: init at 3.0.5
Date: Sun, 22 Jan 2023 13:50:17 +0000
Message-ID: <212112.patch.b74b3cb87088@nixpkgs.nixlore.dev>
In-Reply-To: <212112@nixpkgs.nixlore.dev>
References: <212112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212112/commits/b74b3cb87088d573e9aae46d9f0463709bfc39e0
X-GitHub-Login: serge-sans-paille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xeus/default.nix | 47 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/libraries/xeus/default.nix

diff --git a/pkgs/development/libraries/xeus/default.nix b/pkgs/development/libraries/xeus/default.nix
new file mode 100644
index 000000000000..3231fa2744c7
--- /dev/null
+++ b/pkgs/development/libraries/xeus/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, doctest
+, nlohmann_json
+, libuuid
+, xtl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xeus";
+  version = "3.0.5";
+
+  src = fetchFromGitHub {
+    owner = "jupyter-xeus";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-LeU4PJ1UKfGqkRKq0/Mn9gjwNmXCy0/2SbjWJrjlOyU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    doctest
+  ];
+
+  buildInputs = [
+    nlohmann_json
+    libuuid
+    xtl
+  ];
+
+  cmakeFlags = [
+    "-DXEUS_BUILD_TESTS=ON"
+  ];
+
+  doCheck = true;
+  preCheck = ''export LD_LIBRARY_PATH=$PWD'';
+
+  meta = with lib; {
+    homepage = "https://xeus.readthedocs.io";
+    description = "C++ implementation of the Jupyter Kernel protocol";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ serge_sans_paille ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d74e32ff8146..a884b2be7b5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18638,6 +18638,8 @@ with pkgs;
 
   xcpretty = callPackage ../development/tools/xcpretty { };
 
+  xeus = callPackage ../development/libraries/xeus { };
+
   xmlindent = callPackage ../development/web/xmlindent {};
 
   xpwn = callPackage ../development/mobile/xpwn {};
