From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scope-lite: init at 0.2.0
Date: Sat, 17 Sep 2022 10:39:34 +0000
Message-ID: <191638.patch.5dc263012500@nixpkgs.nixlore.dev>
In-Reply-To: <191638@nixpkgs.nixlore.dev>
References: <191638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191638/commits/5dc2630125007bc3d08381aebbf09ea99ff4e747
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/scope-lite/default.nix          | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/libraries/scope-lite/default.nix

diff --git a/pkgs/development/libraries/scope-lite/default.nix b/pkgs/development/libraries/scope-lite/default.nix
new file mode 100644
index 000000000000..40cad6a5fc3c
--- /dev/null
+++ b/pkgs/development/libraries/scope-lite/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, cmake, fetchFromGitHub, lib }: let
+  version = "0.2.0";
+in stdenv.mkDerivation {
+  name = "scope-lite-${version}";
+
+  src = fetchFromGitHub {
+    owner = "martinmoene";
+    repo = "scope-lite";
+    rev = "v${version}";
+    hash = "sha256-/Vu3blgyEOQRFqhQjuT/6ukV0iWA0TdPrLnt2Z/gd6E=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "A migration path to C++ library extensions scope_exit, scope_fail, scope_success, unique_resource";
+    license = lib.licenses.boost;
+    maintainers = [ lib.maintainers.shlevy ];
+    homepage = "https://github.com/martinmoene/scope-lite";
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 281b0fd328dd..b4b9d68e5ca4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20400,6 +20400,8 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
+  scope-lite = callPackage ../development/libraries/scope-lite { };
+
   SDL = callPackage ../development/libraries/SDL ({
     inherit (darwin.apple_sdk.frameworks) OpenGL CoreAudio CoreServices AudioUnit Kernel Cocoa GLUT;
   } // lib.optionalAttrs stdenv.hostPlatform.isAndroid {
