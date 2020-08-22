From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix: depend on rpi tools to pickup libbcm_host.so
Date: Sat, 22 Aug 2020 20:01:09 +0000
Message-ID: <96028.patch.af3a16e79ec3@nixpkgs.nixlore.dev>
In-Reply-To: <96028@nixpkgs.nixlore.dev>
References: <96028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96028/commits/af3a16e79ec3fc9e473fb982361050f76042a310
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/picamera/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/picamera/default.nix b/pkgs/development/python-modules/picamera/default.nix
index be5b62af61b7..65cc0bf4f241 100644
--- a/pkgs/development/python-modules/picamera/default.nix
+++ b/pkgs/development/python-modules/picamera/default.nix
@@ -3,6 +3,7 @@
 , numpy
 , fetchPypi
 , fetchpatch
+, raspberrypi-tools
 }:
 let
   pname = "picamera";
@@ -23,6 +24,8 @@ buildPythonPackage rec {
   patches = [
     removeCustomInstallCommandPatch
   ];
+
+  buildInputs = [ raspberrypi-tools ];
   propagatedBuildInputs = [ numpy ];
 
   meta = with lib; {
