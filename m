From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tauon: 1.14.0 -> 1.15.1
Date: Thu, 10 Dec 2026 17:48:13 +0000
Message-ID: <600440.patch.1cdd5b2e47a3@nixpkgs.nixlore.dev>
In-Reply-To: <600440@nixpkgs.nixlore.dev>
References: <600440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600440/commits/1cdd5b2e47a3f5d3644a570e53645d66fdb8e5ac
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauon/package.nix             |  8 +++--
 .../python-modules/janome/package.nix         | 32 +++++++++++++++++++
 2 files changed, 38 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/janome/package.nix

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index c21f238c3416..8c7ba1fa92e0 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -31,14 +31,15 @@
   pulseaudio,
   rustPlatform,
   withDiscordRPC ? true,
+  withTransliteration ? true,
 }:
 let
-  version = "14.0.0";
+  version = "15.1.1";
   src = fetchFromGitHub {
     owner = "Taiko2k";
     repo = "Tauon";
     tag = "v${version}";
-    hash = "sha256-IKPNXKVI1hDrl3uJEBqYu2HU4YewaP1L0tJ6bup3YG8=";
+    hash = "sha256-zBysTeFC/6m0PYu58P1OPt3cQkaLr+0BaWdUjqSUTKo=";
   };
 
   lrclib-solver = rustPlatform.buildRustPackage {
@@ -135,9 +136,12 @@ python3Packages.buildPythonApplication {
       setproctitle
       tidalapi
       unidecode
+      watchdog
       zeroconf
     ]
     ++ lib.optional withDiscordRPC pypresence
+    # ~400MB with DB
+    ++ lib.optional withTransliteration janome
     ++ lib.optional stdenv.hostPlatform.isLinux dbus-python;
 
   makeWrapperArgs = [
diff --git a/pkgs/development/python-modules/janome/package.nix b/pkgs/development/python-modules/janome/package.nix
new file mode 100644
index 000000000000..10ed27cf5f15
--- /dev/null
+++ b/pkgs/development/python-modules/janome/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "";
+  version = "";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "";
+  };
+
+  # build-system = [  ];
+
+  # dependencies = [
+  # ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "TODO";
+    homepage = "TODO";
+    license = lib.TODO;
+    maintainers = with lib.maintainers; [ alfarel ];
+  };
+})
