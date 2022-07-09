From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-build-profiler: init at unstable-2022-07-09
Date: Sat, 09 Jul 2022 21:36:15 +0000
Message-ID: <180894.patch.b22a172c4b92@nixpkgs.nixlore.dev>
In-Reply-To: <180894@nixpkgs.nixlore.dev>
References: <180894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180894/commits/b22a172c4b92800cda253c766b8d430f7aad3c2e
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix-build-profiler/default.nix            | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/nix-build-profiler/default.nix

diff --git a/pkgs/development/python-modules/nix-build-profiler/default.nix b/pkgs/development/python-modules/nix-build-profiler/default.nix
new file mode 100644
index 000000000000..c12a554e2638
--- /dev/null
+++ b/pkgs/development/python-modules/nix-build-profiler/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, psutil
+, prefixed
+, gnumake-tokenpool
+, writeText
+}:
+
+buildPythonPackage rec {
+  pname = "nix-build-profiler";
+  version = "unstable-2022-07-09";
+
+  src = fetchFromGitHub {
+    owner = "milahu";
+    repo = "nix-build-profiler";
+    rev = "24559407783b46a20095813ba1d02ef4ad305089";
+    sha256 = "Iv8TJCFOv7i0+or2ERpgDpEmFbE7Y99UE4ysfv+iGQU=";
+  };
+
+  propagatedBuildInputs = [
+    psutil
+    prefixed
+    gnumake-tokenpool
+  ];
+
+  setupHook = writeText "setup-hook.sh" ''
+    startNixBuildProfiler() {
+      echo "Starting nix-build-profiler"
+      nix-build-profiler &
+    }
+    prePhases+=" startNixBuildProfiler"
+  '';
+
+  meta = with lib; {
+    description = "Profile CPU and memory usage of nix-build";
+    longDescription = ''
+      Usage:
+
+      ```nix
+      mkDerivation {
+        nativeBuildInputs = [ nix-build-profiler ];
+      }
+      ```
+    '';
+    homepage = "https://github.com/milahu/nix-build-profiler";
+    license = licenses.mit;
+    maintainers = with maintainers; [ milahu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aef1b0d68b91..63d4ef98b118 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34352,6 +34352,10 @@ with pkgs;
 
   nix-simple-deploy = callPackage ../tools/package-management/nix-simple-deploy { };
 
+  nix-build-profiler = callPackage ../development/python-modules/nix-build-profiler {
+    inherit (python3Packages) buildPythonPackage psutil prefixed gnumake-tokenpool;
+  };
+
   alejandra = callPackage ../tools/nix/alejandra { };
 
   nixfmt = haskell.lib.compose.justStaticExecutables haskellPackages.nixfmt;
