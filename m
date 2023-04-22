From: "Ellie Hermaszewska" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vkd3d: init at 1.7
Date: Sat, 22 Apr 2023 05:06:51 +0000
Message-ID: <227546.patch.7d7d95d871f3@nixpkgs.nixlore.dev>
In-Reply-To: <227546@nixpkgs.nixlore.dev>
References: <227546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227546/commits/7d7d95d871f35d3d8e54ce705d9ae665227daa9e
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vkd3d/default.nix | 26 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/vkd3d/default.nix

diff --git a/pkgs/development/libraries/vkd3d/default.nix b/pkgs/development/libraries/vkd3d/default.nix
new file mode 100644
index 000000000000..f06efd6c1cb7
--- /dev/null
+++ b/pkgs/development/libraries/vkd3d/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitLab, autoreconfHook, pkg-config, wine, flex, bison
+, vulkan-headers, spirv-headers, vulkan-loader }:
+
+stdenv.mkDerivation rec {
+  pname = "vkd3d";
+  version = "1.7";
+
+  nativeBuildInputs = [ autoreconfHook pkg-config wine flex bison ];
+  buildInputs = [ vulkan-loader vulkan-headers spirv-headers ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.winehq.org";
+    owner = "wine";
+    repo = pname;
+    rev = "${pname}-${version}";
+    sha256 = "sha256-s5YNA+CjWoYk1tkBYYGfOsI2eXtXPtd1oHVeFFJIWn8=";
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.winehq.org/wine/vkd3d";
+    description = "A 3D graphics library with an API very similar, but not identical, to Direct3D 12";
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ expipiplus1 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab2a07cf481e..b001e9f93f7d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24154,6 +24154,8 @@ with pkgs;
     hdf5 = hdf5.override { usev110Api = true; };
   };
 
+  vkd3d = callPackage ../development/libraries/vkd3d {};
+
   vkdisplayinfo = callPackage ../tools/graphics/vkdisplayinfo { };
 
   vkdt = callPackage ../applications/graphics/vkdt { };
