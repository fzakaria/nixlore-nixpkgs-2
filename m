From: =?utf-8?q?=E7=99=BE=E5=9C=B0_=E5=B8=8C=E7=95=99=E8=80=B6?= <65301509+KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openxr-hpp: init at 1.0.26
Date: Sat, 17 Dec 2022 07:25:17 +0000
Message-ID: <206491.patch.9a0066b97318@nixpkgs.nixlore.dev>
In-Reply-To: <206491@nixpkgs.nixlore.dev>
References: <206491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206491/commits/9a0066b97318e50a1cabfe8c6840e8248d9bb9cf
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../libraries/openxr-hpp/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/libraries/openxr-hpp/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d51ea84e9efb..18f7373c879e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7710,6 +7710,12 @@
     githubId = 2422454;
     name = "Kai Wohlfahrt";
   };
+  kyaru = {
+    email = "65301509+KiruyaMomochi@users.noreply.github.com";
+    github = "KiruyaMomochi";
+    githubId = 65301509;
+    name = "Kiruya Momochi";
+  };
   kyleondy = {
     email = "kyle@ondy.org";
     github = "KyleOndy";
diff --git a/pkgs/development/libraries/openxr-hpp/default.nix b/pkgs/development/libraries/openxr-hpp/default.nix
new file mode 100644
index 000000000000..6158755e051d
--- /dev/null
+++ b/pkgs/development/libraries/openxr-hpp/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, fetchFromGitHub
+, cmake
+, stdenv
+, python3
+, python3Packages
+, vulkan-loader
+, vulkan-headers
+, openxr-loader
+, gtest
+}:
+stdenv.mkDerivation rec {
+  pname = "openxr-hpp";
+  version = "1.0.26";
+
+  src = fetchFromGitHub {
+    owner = "KhronosGroup";
+    repo = "OpenXR-HPP";
+    rev = "release-${version}";
+    hash = "sha256-JEqE5QLpgec+/RMWrmGCi6w7/n53t9ThjxwbgqT4lNk=";
+  };
+
+  nativeBuildInputs = [ cmake python3 python3Packages.jinja2 vulkan-loader vulkan-headers openxr-loader ];
+
+  cmakeFlags = [
+    "-DBUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DSKIP_EZVCPKG=ON"
+    "-DOPENXR_SDK_SRC_DIR=${openxr-loader.src}"
+  ];
+
+  buildPhase = ''
+    make generate_headers
+  '';
+
+  doCheck = true;
+  checkInputs = [ gtest ];
+
+  meta = with lib; {
+    description = "Open-Source OpenXR C++ language projection";
+    homepage = "https://github.com/KhronosGroup/OpenXR-Hpp";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ kyaru ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2381736a3c08..b02a76c41c2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24193,6 +24193,8 @@ with pkgs;
 
   openxr-loader = callPackage ../development/libraries/openxr-loader { };
 
+  openxr-hpp = callPackage ../development/libraries/openxr-hpp { };
+
   osrm-backend = callPackage ../servers/osrm-backend { };
 
   oven-media-engine = callPackage ../servers/misc/oven-media-engine { };
