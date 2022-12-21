From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] lomiri: init at unstable-2022-12-21
Date: Wed, 21 Dec 2022 09:25:56 +0000
Message-ID: <207080.patch.fe6ae55146fb@nixpkgs.nixlore.dev>
In-Reply-To: <207080@nixpkgs.nixlore.dev>
References: <207080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207080/commits/fe6ae55146fb2b0686875fa6aca7987fade625dc
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix | 40 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
new file mode 100644
index 000000000000..773f6191a755
--- /dev/null
+++ b/pkgs/desktops/lomiri/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, pkgs
+, mkDerivation
+, fetchFromGitLab
+, cmake
+, extra-cmake-modules
+, lomiri-api
+, qtmir
+}:
+
+mkDerivation rec {
+  pname = "lomiri";
+  version = "unstable-2022-12-21";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "ubports";
+    repo = "development/core/lomiri";
+    rev = "78416b0b81d68ec90e5e02f43d2f98a2a3969efb";
+    sha256 = "sha256-hDWEdc7+teKu4Aj57V8N8u0nkHHHh2lKf5Psx2S0QXQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    lomiri-api
+    qtmir
+  ];
+
+  meta = with lib; {
+    description = "Convergent desktop environment (formerly known as unity8)";
+    homepage = "https://gitlab.com/ubports/development/core/lomiri";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ onny ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6167e50bc3bd..9e229650df41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9320,6 +9320,8 @@ with pkgs;
 
   loki = callPackage ../development/libraries/loki { stdenv = gcc10StdenvCompat; };
 
+  lomiri = libsForQt5.callPackage ../desktops/lomiri { };
+
   longview = callPackage ../servers/monitoring/longview { };
 
   lorien = callPackage ../applications/graphics/lorien { };
