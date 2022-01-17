From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chore: split resolvelib into two versions
Date: Mon, 17 Jan 2022 14:48:54 +0000
Message-ID: <155380.patch.28b9f2352742@nixpkgs.nixlore.dev>
In-Reply-To: <155380@nixpkgs.nixlore.dev>
References: <155380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155380/commits/28b9f2352742b35edbec93890cf60e4ecb1be115
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix    |  4 ++--
 .../python-modules/resolvelib/default.nix           | 13 +++++--------
 pkgs/top-level/python-packages.nix                  | 13 ++++++++++++-
 3 files changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index a580719fcfe2..9cb6de189c0d 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -15,7 +15,7 @@
 , pycrypto
 , pyyaml
 , requests
-, resolvelib
+, resolvelib-0_5
 , scp
 , windowsSupport ? false, pywinrm
 , xmltodict
@@ -56,7 +56,7 @@ buildPythonPackage rec {
     jinja2
     packaging
     pyyaml
-    resolvelib
+    resolvelib-0_5
     # optional dependencies
     junit-xml
     lxml
diff --git a/pkgs/development/python-modules/resolvelib/default.nix b/pkgs/development/python-modules/resolvelib/default.nix
index 874485844c77..d670edb3e158 100644
--- a/pkgs/development/python-modules/resolvelib/default.nix
+++ b/pkgs/development/python-modules/resolvelib/default.nix
@@ -1,4 +1,6 @@
-{ lib
+{ version
+, sha256
+, lib
 , buildPythonPackage
 , fetchFromGitHub
 , commentjson
@@ -7,18 +9,13 @@
 
 buildPythonPackage rec {
   pname = "resolvelib";
-  # Currently this package is only used by Ansible and breaking changes
-  # are frequently introduced, so when upgrading ensure the new version
-  # is compatible with Ansible
-  # https://github.com/NixOS/nixpkgs/pull/128636
-  # https://github.com/ansible/ansible/blob/devel/requirements.txt
-  version = "0.8.1";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "sarugaku";
     repo = "resolvelib";
     rev = version;
-    sha256 = "sha256-QDHEdVET7HN2ZCKxNUMofabR+rxJy0erWhNQn94D7eI=";
+    inherit sha256;
   };
 
   checkInputs = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53e76f913c77..c99724f9e844 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8493,7 +8493,18 @@ in {
 
   resampy = callPackage ../development/python-modules/resampy { };
 
-  resolvelib = callPackage ../development/python-modules/resolvelib { };
+  resolvelib-0_5 = callPackage ../development/python-modules/resolvelib {
+    # when upgrading ensure the new version is compatible with Ansible
+    # https://github.com/NixOS/nixpkgs/pull/128636
+    # https://github.com/ansible/ansible/blob/devel/requirements.txt
+    version = "0.5.5";
+    sha256 = "sha256-+y3RjPmPXf403cGobHkawsyf7ofsywoaeJdGiM52G6U=";
+  };
+
+  resolvelib = callPackage ../development/python-modules/resolvelib {
+    version = "0.8.1";
+    sha256 = "sha256-QDHEdVET7HN2ZCKxNUMofabR+rxJy0erWhNQn94D7eI=";
+  };
 
   responses = callPackage ../development/python-modules/responses { };
 
