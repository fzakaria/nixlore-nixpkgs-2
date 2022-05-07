From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] verdict: init at 1.4.0
Date: Sat, 07 May 2022 09:39:11 +0000
Message-ID: <171934.patch.d7d6ed9020a8@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/d7d6ed9020a81278a9e68b6d9368eb7965cfb04a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/verdict/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/libraries/verdict/default.nix

diff --git a/pkgs/development/libraries/verdict/default.nix b/pkgs/development/libraries/verdict/default.nix
new file mode 100644
index 000000000000..353b18ae6bfc
--- /dev/null
+++ b/pkgs/development/libraries/verdict/default.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, gtest
+}:
+
+stdenv.mkDerivation rec {
+  pname = "verdict";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "sandialabs";
+    repo = "verdict";
+    rev = version;
+    sha256 = "GvCL1yxYIvZWgIf3QSSCsKDhzDTAttB7t7uUGVXponM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  checkInputs = [
+    gtest
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Compute quality functions of 2 and 3-dimensional regions";
+    homepage = "https://github.com/sandialabs/verdict";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 567718f56957..8fa6b184aa5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20999,6 +20999,8 @@ with pkgs;
 
   vcg = callPackage ../development/libraries/vcg { };
 
+  verdict = callPackage ../development/libraries/verdict { };
+
   vid-stab = callPackage ../development/libraries/vid-stab {
     inherit (llvmPackages) openmp;
   };
