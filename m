From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyyaml: use version 5.4.1 if built with python2
Date: Sat, 15 Jan 2022 19:18:52 +0000
Message-ID: <155144.patch.d2cb4f51b599@nixpkgs.nixlore.dev>
In-Reply-To: <155144@nixpkgs.nixlore.dev>
References: <155144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155144/commits/d2cb4f51b5993adfbcea140ce01ea0a975344a12
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyYAML 6.0 dropped support for python2, so this patch unbreaks
python2 packages that depend on PyYAML.

See #155121
---
 pkgs/development/python-modules/pyyaml/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyyaml/default.nix b/pkgs/development/python-modules/pyyaml/default.nix
index 2c0e893b9c50..f05963ad3227 100644
--- a/pkgs/development/python-modules/pyyaml/default.nix
+++ b/pkgs/development/python-modules/pyyaml/default.nix
@@ -9,15 +9,16 @@
 
 buildPythonPackage rec {
   pname = "PyYAML";
-  version = "6.0";
-
-  disabled = pythonOlder "3.6";
+  version = if pythonOlder "3.6" then "5.4.1" else "6.0";
 
   src = fetchFromGitHub {
     owner = "yaml";
     repo = "pyyaml";
     rev = version;
-    sha256 = "sha256-wcII32mRgRRmAgojntyxBMQkjvxU2jylCgVzlHAj2Xc=";
+    sha256 =
+      if pythonOlder "3.6"
+      then "sha256-VUqnlOF/8zSOqh6JoEYOsfQ0P4g+eYqxyFTywgCS7gM="
+      else "sha256-wcII32mRgRRmAgojntyxBMQkjvxU2jylCgVzlHAj2Xc=";
   };
 
   nativeBuildInputs = [ cython ];
