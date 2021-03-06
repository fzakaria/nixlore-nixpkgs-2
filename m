From: "Jelle Besseling" <jelle@pingiun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.APScheduler: add setuptools
Date: Sat, 06 Mar 2021 20:02:02 +0000
Message-ID: <115286.patch.33d7a98f9a46@nixpkgs.nixlore.dev>
In-Reply-To: <115286@nixpkgs.nixlore.dev>
References: <115286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115286/commits/33d7a98f9a46123fac6956b2e34e5b74649bea8e
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

APScheduler requires setuptools as a propagatedBuildInput
---
 pkgs/development/python-modules/APScheduler/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/APScheduler/default.nix b/pkgs/development/python-modules/APScheduler/default.nix
index d1ac191489ad..32a9dda6c876 100644
--- a/pkgs/development/python-modules/APScheduler/default.nix
+++ b/pkgs/development/python-modules/APScheduler/default.nix
@@ -15,6 +15,7 @@
 , tzlocal
 , funcsigs
 , futures
+, setuptools
 , isPy3k
 }:
 
@@ -47,12 +48,15 @@ buildPythonPackage rec {
     pytz
     tzlocal
     funcsigs
+    setuptools
   ] ++ lib.optional (!isPy3k) futures;
 
   checkPhase = ''
     py.test
   '';
 
+  pythonImportsCheck = [ "apscheduler" ];
+
   # Somehow it cannot find pytestcov
   doCheck = false;
 
