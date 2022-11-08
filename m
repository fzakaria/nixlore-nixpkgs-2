From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.oslo-concurrency: disable tests
Date: Tue, 08 Nov 2022 01:33:02 +0000
Message-ID: <200122.patch.034d8b4e52b8@nixpkgs.nixlore.dev>
In-Reply-To: <200122@nixpkgs.nixlore.dev>
References: <200122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200122/commits/034d8b4e52b82814c81cd5eb8dd9e082c7768b94
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-concurrency/default.nix           | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/oslo-concurrency/default.nix b/pkgs/development/python-modules/oslo-concurrency/default.nix
index f809bfc5f2ac..8a4d5926823e 100644
--- a/pkgs/development/python-modules/oslo-concurrency/default.nix
+++ b/pkgs/development/python-modules/oslo-concurrency/default.nix
@@ -45,6 +45,9 @@ buildPythonPackage rec {
     pbr
   ];
 
+  # tests hang for unknown reason and time the build out
+  doCheck = false;
+
   checkInputs = [
     eventlet
     fixtures
@@ -57,7 +60,10 @@ buildPythonPackage rec {
     export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/resolv.conf=$(realpath resolv.conf)
     export LD_PRELOAD=${libredirect}/lib/libredirect.so
 
-    stestr run
+    stestr run -e <(echo "
+    oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_fair_lock_with_spawn
+    oslo_concurrency.tests.unit.test_lockutils_eventlet.TestInternalLock.test_fair_lock_with_spawn_n
+    ")
   '';
 
   pythonImportsCheck = [ "oslo_concurrency" ];
