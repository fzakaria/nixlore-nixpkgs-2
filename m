From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/61] gloo: init at unstable-2022-10-17
Date: Mon, 30 Jan 2023 10:02:10 +0000
Message-ID: <213532.patch.116a720c286f@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/116a720c286ff1908e834a2229d07768ceb7ba05
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/gloo/default.nix   | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/gloo/default.nix

diff --git a/pkgs/development/libraries/science/math/gloo/default.nix b/pkgs/development/libraries/science/math/gloo/default.nix
new file mode 100644
index 000000000000..180dd200c512
--- /dev/null
+++ b/pkgs/development/libraries/science/math/gloo/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gloo";
+  version = "unstable-2022-10-17";
+
+  src = fetchFromGitHub {
+    owner = "facebookincubator";
+    repo = "gloo";
+    # repo has no tags. use latest commit with passing tests
+    rev = "a01540ec3dabd085ad2579aa2b7a004406e2793b";
+    sha256 = "sha256-ks4tac6JuV2cEhihayE2zm0Pq6slrzW+7CHDSg3BDOc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    homepage = "https://github.com/facebookincubator/gloo";
+    description = "Collective communications library with various primitives for multi-machine training";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ milahu ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 546dd6a3bb75..188e75b56337 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4713,6 +4713,8 @@ with pkgs;
 
   glock = callPackage ../development/tools/glock { };
 
+  gloo = callPackage ../development/libraries/science/math/gloo { };
+
   glslviewer = callPackage ../development/tools/glslviewer {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
