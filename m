From: "Jenkin Schibel" <jenkin.schibel@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revup: init at 0.1.4
Date: Fri, 03 Feb 2023 20:11:43 +0000
Message-ID: <214411.patch.0111005bdf1e@nixpkgs.nixlore.dev>
In-Reply-To: <214411@nixpkgs.nixlore.dev>
References: <214411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214411/commits/0111005bdf1e34a6088d1a3c26d17926a012bba6
X-GitHub-Login: dukeofcool199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  7 ++++-
 .../python-modules/revup/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/revup/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5625c87f4a6e..1b155171edb1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3973,6 +3973,12 @@
     githubId = 24233408;
     name = "Ate Eskola";
   };
+  dukeofcool199 = {
+    email = "jenkin.schibel@protonmail.com";
+    github = "dukeofcool199";
+    githubId = 11435199;
+    name = "Jenkin Schibel";
+  };
   dump_stack = {
     email = "root@dumpstack.io";
     github = "jollheef";
@@ -16484,7 +16490,6 @@
   };
   zyansheep = {
     email = "zyansheep@protonmail.com";
-    github = "zyansheep";
     githubId = 20029431;
     name = "Zyansheep";
   };
diff --git a/pkgs/development/python-modules/revup/default.nix b/pkgs/development/python-modules/revup/default.nix
new file mode 100644
index 000000000000..20aa0c7a8301
--- /dev/null
+++ b/pkgs/development/python-modules/revup/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchPypi
+, aiohttp
+, rich
+}:
+
+buildPythonPackage rec {
+  pname = "revup";
+  version = "0.1.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-JUQqKKIilb5Gl3ZsfXO4OaSoyD/WyfcUkT7x+e4xu0Y=";
+  };
+
+  propagatedBuildInputs = [
+    aiohttp
+    rich
+  ];
+
+  meta = with lib; {
+    description = "a command-line tool that allow developers to iterate faster on parallel changes and reduce the overhead of creating and maintaining code reviews in Github.";
+    homepage = "https://github.com/Skydio/revup";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dukeofcool199 ];
+    mainProgram = "revup";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2c26c8dddda..4f6078ff6d41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18564,6 +18564,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  revup = with python3Packages; callPackage ../development/python-modules/revup {};
+
   spruce = callPackage ../development/tools/misc/spruce {};
 
   sqlc = callPackage ../development/tools/database/sqlc { };
