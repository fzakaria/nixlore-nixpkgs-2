From: "elseym" <elseym@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: 1.16.0 -> 1.16.2
Date: Sun, 21 Feb 2021 14:31:36 +0000
Message-ID: <113912.patch.c328e715dbda@nixpkgs.nixlore.dev>
In-Reply-To: <113912@nixpkgs.nixlore.dev>
References: <113912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113912/commits/c328e715dbda031e3037f66a554f87d7c914d963
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not related to the version bump:
* add pillow for fonts support
---
 pkgs/tools/misc/esphome/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
index dba1b4b44909..be676b67a83f 100644
--- a/pkgs/tools/misc/esphome/default.nix
+++ b/pkgs/tools/misc/esphome/default.nix
@@ -11,11 +11,11 @@ let
 
 in python.pkgs.buildPythonApplication rec {
   pname = "esphome";
-  version = "1.16.0";
+  version = "1.16.2";
 
   src = python.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "0pvwzkdcpjqdf7lh1k3xv1la5v60lhjixzykapl7f2xh71fbm144";
+    sha256 = "1b3g64ksj9w83pr69rmrjp5j1ahaq9bmcm5rhnd9x86na7fk3ic7";
   };
 
   ESPHOME_USE_SUBPROCESS = "";
@@ -23,7 +23,7 @@ in python.pkgs.buildPythonApplication rec {
   propagatedBuildInputs = with python.pkgs; [
     voluptuous pyyaml paho-mqtt colorlog colorama
     tornado protobuf tzlocal pyserial ifaddr
-    protobuf click
+    protobuf click pillow
   ];
 
   # remove all version pinning (E.g tornado==5.1.1 -> tornado)
