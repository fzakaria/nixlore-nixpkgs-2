From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amdvlk: init at v-2020.Q2.4
Date: Sat, 06 Jun 2020 16:56:58 +0000
Message-ID: <89675.patch.7c6875409f21@nixpkgs.nixlore.dev>
In-Reply-To: <89675@nixpkgs.nixlore.dev>
References: <89675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89675/commits/7c6875409f21a152bd8f71e12099ced3e44cd1fb
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/amdvlk/default.nix | 44 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/os-specific/linux/amdvlk/default.nix

diff --git a/pkgs/os-specific/linux/amdvlk/default.nix b/pkgs/os-specific/linux/amdvlk/default.nix
new file mode 100644
index 000000000000..9d6bcc6ad1a3
--- /dev/null
+++ b/pkgs/os-specific/linux/amdvlk/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, cmake, pkgconfig, wayland, python3, fetchRepoProject, libffi, perl, xorg, openssl }:
+
+stdenv.mkDerivation rec {
+  pname = "amdvlk";
+  version = "v-2020.Q2.4";
+
+  src = fetchRepoProject {
+    name = "amdvlk-src";
+    manifest = "https://github.com/GPUOpen-Drivers/AMDVLK.git";
+    rev = "fc576d9b331e8b86c1881f4b2385af8a093baef0";
+    sha256 = "0bbpbyxnnl3pxx8aycv59kgilw5m6ddrida1gqfjblhc30mr0ivg";
+  };
+
+  preConfigure = ''
+    cd drivers/xgl
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_WAYLAND_SUPPORT=ON"
+  ];
+
+  buildInputs = [
+    wayland
+    libffi
+    xorg.libX11
+    xorg.libxshmfence
+    openssl
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkgconfig
+    python3
+    perl
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/GPUOpen-Drivers/AMDVLK.git";
+    description = "AMD Open Source Driver for Vulkan®";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ alexarice ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd298ce24ea2..f296ce808b73 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16948,6 +16948,8 @@ in
 
     amdgpu-pro = callPackage ../os-specific/linux/amdgpu-pro { };
 
+    amdvlk = callPackage ../os-specific/linux/amdvlk { };
+
     anbox = callPackage ../os-specific/linux/anbox/kmod.nix { };
 
     batman_adv = callPackage ../os-specific/linux/batman-adv {};
