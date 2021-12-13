From: "Jimmy Brisson" <theotherjimmy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pypemicro: init at 0.1.7
Date: Mon, 13 Dec 2021 18:49:55 +0000
Message-ID: <150586.patch.6d6b9ab0ae89@nixpkgs.nixlore.dev>
In-Reply-To: <150586@nixpkgs.nixlore.dev>
References: <150586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150586/commits/6d6b9ab0ae8959bfa58955f2d891145fc2365f70
X-GitHub-Login: theotherjimmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And add me as a maintainer :)
---
 maintainers/maintainer-list.nix               |  6 +++++
 .../python-modules/pypemicro/default.nix      | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypemicro/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bf786373f7e9..f77ca5798d9c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11660,6 +11660,12 @@
     githubId = 3105057;
     name = "Jan Beinke";
   };
+  theotherjimmy = {
+    email = "theotherjimmy@gmail.com";
+    github = "theotherjimmy";
+    name = "Jimmy Brisson";
+    githubId = 685409;
+  };
   therealansh = {
     email = "tyagiansh23@gmail.com";
     github = "therealansh";
diff --git a/pkgs/development/python-modules/pypemicro/default.nix b/pkgs/development/python-modules/pypemicro/default.nix
new file mode 100644
index 000000000000..a8da840eeeb6
--- /dev/null
+++ b/pkgs/development/python-modules/pypemicro/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, fetchPypi }:
+buildPythonPackage rec {
+  version = "0.1.7";
+  pname = "pypemicro";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-G2RXDhXy7IGcrEMVQrsT14nb2KhC5QQrmF4lhe1iDgU=";
+  };
+  meta = {
+    description = "A Python interface for PEMicro debug probes";
+    longDescription = ''
+      This is simple package that provides Python interface for PEMicro
+      debug probes precompiled libraries. The package provides most of
+      functionality of the PEMicro libraries and their debug probes.
+
+      The package is tested only with Multilink/FX and Cyclone/FX probes
+      on NXP ARM microcontrollers.
+    '';
+    homepage = "https://github.com/nxpmicro/pypemicro";
+    license = [ lib.licenses.bsd3 ];
+    maintainers = [ lib.maintainers.theotherjimmy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c1941da85a5f..5960ce5b0329 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5873,6 +5873,8 @@ in {
 
   pynx584 = callPackage ../development/python-modules/pynx584 { };
 
+  pypemicro = callPackage ../development/python-modules/pypemicro { };
+
   pypoint = callPackage ../development/python-modules/pypoint { };
 
   pypoolstation = callPackage ../development/python-modules/pypoolstation { };
