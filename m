From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sanic: disable some tests again
Date: Thu, 26 May 2022 21:29:44 +0000
Message-ID: <174805.patch.670eb1f188da@nixpkgs.nixlore.dev>
In-Reply-To: <174805@nixpkgs.nixlore.dev>
References: <174805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174805/commits/670eb1f188da689a963d0c467df95aa06eae0ce6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently those tests still need to be disabled.

(cherry picked from commit b79448d4ee77c85d3b090cc2f2870c5bf2362fa0)
---
 pkgs/development/python-modules/sanic/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 2158b96daa40..e69579c93589 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -87,6 +87,11 @@ buildPythonPackage rec {
     # Fails to parse cmdline arguments
     "test_dev"
     "test_auto_reload"
+    "test_host_port_ipv6_loopback"
+    "test_num_workers"
+    "test_debug"
+    "test_access_logs"
+    "test_noisy_exceptions"
     # OSError: foo
     "test_bad_headers"
     "test_create_server_trigger_events"
@@ -100,6 +105,8 @@ buildPythonPackage rec {
     "test_keep_alive_connection_context"
     # Racy tests
     "test_keep_alive_client_timeout"
+    "test_keep_alive_server_timeout"
+    "test_zero_downtime"
   ];
 
   disabledTestPaths = [
