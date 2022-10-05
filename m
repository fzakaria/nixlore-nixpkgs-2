From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsrt: init at 20210918
Date: Wed, 05 Oct 2022 10:22:30 +0000
Message-ID: <194571.patch.33a08934ffda@nixpkgs.nixlore.dev>
In-Reply-To: <194571@nixpkgs.nixlore.dev>
References: <194571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194571/commits/33a08934ffda2308bbbbc2d6f72e39d15c653812
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libsrt/default.nix | 25 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/os-specific/linux/libsrt/default.nix

diff --git a/pkgs/os-specific/linux/libsrt/default.nix b/pkgs/os-specific/linux/libsrt/default.nix
new file mode 100644
index 000000000000..3878dca42753
--- /dev/null
+++ b/pkgs/os-specific/linux/libsrt/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, lib, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "libsrt";
+  version = "20210918";
+
+  src = fetchFromGitHub {
+    owner = "faragon";
+    repo = "libsrt";
+    rev = "eee28e6dfc23f76c7b8f76f32ef68418619064be";
+    sha256 = "sha256-zv47HSqULGUrVAgF05Myn5MO0G8Zt+uummHlxr2AIy4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = with lib; {
+    description = "libsrt: Safe Real-Time library for the C programming language";
+    homepage = "https://github.com/faragon/libsrt";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ sebtm ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be4c2b3183c9..241baa2a6c52 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24774,6 +24774,8 @@ with pkgs;
 
   libsmbios = callPackage ../os-specific/linux/libsmbios { };
 
+  libsrt = callPackage ../os-specific/linux/libsrt { };
+
   libsurvive = callPackage ../development/libraries/libsurvive { };
 
   lm_sensors = callPackage ../os-specific/linux/lm-sensors { };
