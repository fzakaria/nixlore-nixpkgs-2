From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] diy: init at unstable-2022-01-04
Date: Sat, 07 May 2022 09:38:54 +0000
Message-ID: <171934.patch.565a7df9843a@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/565a7df9843a84bcab6f14e1b95c3931c3479228
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/diy/default.nix | 49 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/libraries/diy/default.nix

diff --git a/pkgs/development/libraries/diy/default.nix b/pkgs/development/libraries/diy/default.nix
new file mode 100644
index 000000000000..d871301b7d5c
--- /dev/null
+++ b/pkgs/development/libraries/diy/default.nix
@@ -0,0 +1,49 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, cmake
+, openmpi
+, unstableGitUpdater
+}:
+
+stdenv.mkDerivation rec {
+  pname = "diy";
+  version = "unstable-2022-01-04";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.kitware.com";
+    owner = "diatomic";
+    repo = "diy";
+    rev = "9246b0bd09368455e8604063a44fe7a93088d789";
+    sha256 = "/rKuwRSEcw9AkyfBAhbYF9z//i/iJ/ZoHtLDzJCurEY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    openmpi
+  ];
+
+  cmakeFlags = [
+    # Slow
+    "-Dbuild_examples=OFF"
+    # Fails to build with “size of array 'altStackMem' is not an integral constant-expression”
+    "-Dbuild_tests=OFF"
+  ];
+
+  passthru = {
+    updateScript = unstableGitUpdater {
+      url = "https://gitlab.kitware.com/diatomic/diy.git";
+    };
+  };
+
+  meta = with lib; {
+    description = "Data-parallel out-of-core library";
+    homepage = "https://gitlab.kitware.com/diatomic/diy";
+    license = licenses.bsd3; # Actually BSD-3-Clause-LBNL
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ abbradar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7fd27865998a..7430b7ab4c74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16978,6 +16978,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
 
+  diy = callPackage ../development/libraries/diy { };
+
   dlib = callPackage ../development/libraries/dlib { };
 
   doctest = callPackage ../development/libraries/doctest { };
