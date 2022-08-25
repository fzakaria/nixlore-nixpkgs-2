From: "firefly-cpp" <iztok@iztok-jr-fister.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] uarmsolver: init at 0.2.4
Date: Thu, 25 Aug 2022 09:03:30 +0000
Message-ID: <188274.patch.a7a4f15ce6f5@nixpkgs.nixlore.dev>
In-Reply-To: <188274@nixpkgs.nixlore.dev>
References: <188274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188274/commits/a7a4f15ce6f5ccd13f5ff5c1e256f0e5e35f94ef
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../machine-learning/uarmsolver/default.nix   | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/science/machine-learning/uarmsolver/default.nix

diff --git a/pkgs/applications/science/machine-learning/uarmsolver/default.nix b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
new file mode 100644
index 000000000000..45ce35e6d829
--- /dev/null
+++ b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  name = "uarmsolver";
+  version = "0.2.4";
+
+  src = fetchFromGitHub {
+   owner = "firefly-cpp";
+   repo = "uARMSolver";
+   rev = "${version}";
+   sha256 = "17px69z0kw0z6cip41c45i6srbw56b0md92i9vbqyzinx8b75mzw";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  installPhase = ''
+   install -D -t $out/bin uARMSolver
+  '';
+
+  meta = with lib; {
+   description = "universal Association Rule Mining Solver";
+   homepage    = "https://github.com/firefly-cpp/uARMSolver";
+   license     = licenses.mit;
+   platforms   = platforms.all;
+   maintainers = with maintainers; [ firefly-cpp ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 087d384479b7..8def9d142971 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34111,6 +34111,8 @@ with pkgs;
 
   sc2-headless = callPackage ../applications/science/machine-learning/sc2-headless { };
 
+  uarmsolver = callPackage ../applications/science/machine-learning/uarmsolver { };
+
   ### SCIENCE/MATH
 
   _4ti2  = callPackage ../applications/science/math/4ti2 { };
