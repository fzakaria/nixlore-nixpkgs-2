From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.python-daemon: disable tests after pytest upgrade
Date: Sat, 06 Jun 2020 03:03:42 +0000
Message-ID: <89586.patch.3fb287a153de@nixpkgs.nixlore.dev>
In-Reply-To: <89586@nixpkgs.nixlore.dev>
References: <89586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89586/commits/3fb287a153de3aa06ccd853c26a8a10e550ee6be
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A git bisect shows this stopped building with adb485bb934e44c7f5e8f83d263acc68e5d48c63.
Many tests appear to need updates.
---
 pkgs/development/python-modules/python-daemon/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-daemon/default.nix b/pkgs/development/python-modules/python-daemon/default.nix
index e33aee6c1c91..2152dbb150c4 100644
--- a/pkgs/development/python-modules/python-daemon/default.nix
+++ b/pkgs/development/python-modules/python-daemon/default.nix
@@ -20,6 +20,10 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ docutils lockfile ];
 
   checkInputs = [ pytest mock testscenarios ];
+
+  # Test suite is not compatible with pytest > 5.3.5
+  doCheck = false;
+
   checkPhase = ''
     pytest -k 'not detaches_process_context \
                 and not standard_stream_file_descriptors'
@@ -35,6 +39,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library to implement a well-behaved Unix daemon process";
     homepage = "https://pagure.io/python-daemon/";
+    changelog = "https://pagure.io/python-daemon/blob/master/f/ChangeLog";
     license = [ licenses.gpl3Plus licenses.asl20 ];
   };
 }
