From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ada-url: init at 2.1.0
Date: Wed, 19 Apr 2023 09:10:22 +0000
Message-ID: <227030.patch.f19500eb9cc0@nixpkgs.nixlore.dev>
In-Reply-To: <227030@nixpkgs.nixlore.dev>
References: <227030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227030/commits/f19500eb9cc09d3baeaf11c438ed6a3d035f41d8
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add https://ada-url.github.io/ada/
---
 .../development/libraries/ada-url/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/libraries/ada-url/default.nix

diff --git a/pkgs/development/libraries/ada-url/default.nix b/pkgs/development/libraries/ada-url/default.nix
new file mode 100644
index 000000000000..5c5a09195a5d
--- /dev/null
+++ b/pkgs/development/libraries/ada-url/default.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, fetchFromGitHub, cmake, cxxopts }:
+
+stdenv.mkDerivation rec {
+  pname = "ada";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "ada-url";
+    repo = "ada";
+    rev = "v${version}";
+    hash = "sha256-jIXZ8TSLMucwvZc+PMQvNBjvhv2S/0Dh6qTTazYv90A=";
+  };
+
+  postPatch = ''
+    substituteInPlace tools/CMakeLists.txt \
+      --replace "import_dependency(cxxopts" "#import_dependency(cxxopts" \
+      --replace "add_dependency(cxxopts)" "find_package(cxxopts REQUIRED)"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    cxxopts
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+  ];
+
+  meta = with lib; {
+    description = "WHATWG-compliant URL parser written in modern C++";
+    homepage = "https://ada-url.github.io/ada/";
+    license = [ licenses.asl20 /* or */ licenses.mit ];
+    maintainers = [ maintainers.marsam ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89d0a2fae172..5934733b26d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19256,6 +19256,8 @@ with pkgs;
 
   activemq = callPackage ../development/libraries/apache-activemq { };
 
+  ada-url = callPackage ../development/libraries/ada-url { };
+
   adns = callPackage ../development/libraries/adns { };
 
   adslib = callPackage ../development/libraries/adslib { };
