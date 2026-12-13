From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.filelock: Fix tests on powerpc64-linux
Date: Sun, 13 Dec 2026 00:35:45 +0000
Message-ID: <601616.patch.f43ee16a91f5@nixpkgs.nixlore.dev>
In-Reply-To: <601616@nixpkgs.nixlore.dev>
References: <601616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601616/commits/f43ee16a91f5cfac004b9fa99871b38de358d463
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/filelock/default.nix       | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index 0c7e64cfc903..f1c836939fc3 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -24,12 +24,25 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-AI4N1G4CMdUnpzlvcCUCzqQmzK/TsdBl9c/Y3GHKHm4=";
   };
 
-  postPatch = ''
+  postPatch =
     # adding python-sbom to build-system would cause infinite recursion
-    substituteInPlace pyproject.toml \
-      --replace-fail '"python-sbom[hatch]>=0.1.2",' "" \
-      --replace-fail 'build.hooks.python-sbom = {}' ""
-  '';
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail '"python-sbom[hatch]>=0.1.2",' "" \
+        --replace-fail 'build.hooks.python-sbom = {}' ""
+    ''
+    # 100 threads + FS access, potential for high pressure on low-parallelism systems
+    # https://github.com/tox-dev/filelock/pull/1201
+    + ''
+      substituteInPlace tests/core/test_threading.py \
+        --replace-fail '@pytest.mark.timeout(60)' '@pytest.mark.timeout(180)'
+    ''
+    # Add support for atomic file exchanges on powerpc64-linux
+    # https://github.com/tox-dev/filelock/pull/1205
+    + ''
+      substituteInPlace src/filelock/_filesystem/_exchange.py \
+        --replace-fail '"ppc64le": 357,' '"ppc64": 357, "ppc64le": 357,'
+    '';
 
   build-system = [
     hatch-fancy-pypi-readme
