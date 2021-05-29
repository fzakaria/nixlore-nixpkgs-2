From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.heisenbridge: Move to python-packages.nix
Date: Sat, 29 May 2021 19:27:29 +0000
Message-ID: <124889.patch.a47ada38279e@nixpkgs.nixlore.dev>
In-Reply-To: <124889@nixpkgs.nixlore.dev>
References: <124889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124889/commits/a47ada38279e9c50f9b5d2ae8a208443a1f248bd
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/heisenbridge/default.nix   | 30 +++++++++++++++++++
 pkgs/servers/heisenbridge/default.nix         | 28 -----------------
 pkgs/top-level/all-packages.nix               |  2 --
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 32 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/python-modules/heisenbridge/default.nix
 delete mode 100644 pkgs/servers/heisenbridge/default.nix

diff --git a/pkgs/development/python-modules/heisenbridge/default.nix b/pkgs/development/python-modules/heisenbridge/default.nix
new file mode 100644
index 000000000000..5bfabf1dd2e5
--- /dev/null
+++ b/pkgs/development/python-modules/heisenbridge/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildPythonPackage, fetchFromGitHub
+, aiohttp, irc, pyyaml, pytestCheckHook
+}:
+
+buildPythonPackage {
+  pname = "heisenbridge";
+  version = "unstable-2021-05-23";
+
+  src = fetchFromGitHub {
+    owner = "hifi";
+    repo = "heisenbridge";
+    rev = "1f8df49b7e89aaeb2cbb5fee68bd29cf3eda079a";
+    sha256 = "sha256-ta6n9hXRdIjfxsLy9jrzZkz6TS50/TYpFOb/BLrRWK4=";
+  };
+
+  propagatedBuildInputs = [
+    aiohttp
+    irc
+    pyyaml
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "A bouncer-style Matrix-IRC bridge.";
+    homepage = "https://github.com/hifi/heisenbridge";
+    license = licenses.mit;
+    maintainers = [ maintainers.sumnerevans ];
+  };
+}
diff --git a/pkgs/servers/heisenbridge/default.nix b/pkgs/servers/heisenbridge/default.nix
deleted file mode 100644
index b308e96cbec2..000000000000
--- a/pkgs/servers/heisenbridge/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, fetchFromGitHub, python3Packages }:
-
-python3Packages.buildPythonPackage rec {
-  pname = "heisenbridge";
-  version = "unstable-2021-05-23";
-
-  src = fetchFromGitHub {
-    owner = "hifi";
-    repo = "heisenbridge";
-    rev = "1f8df49b7e89aaeb2cbb5fee68bd29cf3eda079a";
-    sha256 = "sha256-ta6n9hXRdIjfxsLy9jrzZkz6TS50/TYpFOb/BLrRWK4=";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    aiohttp
-    irc
-    pyyaml
-  ];
-
-  checkInputs = [ python3Packages.pytestCheckHook ];
-
-  meta = with lib; {
-    description = "A bouncer-style Matrix-IRC bridge.";
-    homepage = "https://github.com/hifi/heisenbridge";
-    license = licenses.mit;
-    maintainers = [ maintainers.sumnerevans ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3877b502a11d..30ee6a3930cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5603,8 +5603,6 @@ in
 
   heimdall-gui = heimdall.override { enableGUI = true; };
 
-  heisenbridge = callPackage ../servers/heisenbridge { };
-
   helio-workstation = callPackage ../applications/audio/helio-workstation { };
 
   hevea = callPackage ../tools/typesetting/hevea { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03ffc1a6bda4..6e50a0eb39f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3097,6 +3097,8 @@ in {
 
   heapdict = callPackage ../development/python-modules/heapdict { };
 
+  heisenbridge = callPackage ../development/python-modules/heisenbridge { };
+
   helpdev = callPackage ../development/python-modules/helpdev { };
 
   helper = callPackage ../development/python-modules/helper { };
