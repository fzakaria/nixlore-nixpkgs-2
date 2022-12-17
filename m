From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.asyncio-mqtt: 0.14.0 -> 0.16.1
Date: Sat, 17 Dec 2022 21:33:30 +0000
Message-ID: <206616.patch.b5767c98717d@nixpkgs.nixlore.dev>
In-Reply-To: <206616@nixpkgs.nixlore.dev>
References: <206616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206616/commits/b5767c98717d4f44f7c1e2cf5ea311d07165e8e8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sbtinstruments/asyncio-mqtt/compare/refs/tags/v0.14.0...v0.16.1

Changelog: https://github.com/sbtinstruments/asyncio-mqtt/blob/v0.16.1/CHANGELOG.md
---
 .../python-modules/asyncio_mqtt/default.nix      | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/asyncio_mqtt/default.nix b/pkgs/development/python-modules/asyncio_mqtt/default.nix
index e76eec4dcf55..448ec3eca2ae 100644
--- a/pkgs/development/python-modules/asyncio_mqtt/default.nix
+++ b/pkgs/development/python-modules/asyncio_mqtt/default.nix
@@ -49,17 +49,17 @@ buildPythonPackage rec {
   disabledTests = [
     # Tests require network access
     "test_client_filtered_messages"
-    "test_client_unfiltered_messages"
-    "test_client_unsubscribe"
-    "test_client_will"
+    "test_client_logger"
+    "test_client_max_concurrent_outgoing_calls"
+    "test_client_no_pending_calls_warnings_with_max_concurrent_outgoing_calls"
+    "test_client_pending_calls_threshold"
     "test_client_tls_context"
     "test_client_tls_params"
+    "test_client_unfiltered_messages"
+    "test_client_unsubscribe"
     "test_client_username_password "
-    "test_client_logger"
-    "test_client_max_concurrent_outgoing_calls"
     "test_client_websockets"
-    "test_client_pending_calls_threshold"
-    "test_client_no_pending_calls_warnings_with_max_concurrent_outgoing_calls"
+    "test_client_will"
     "test_multiple_messages_generators"
   ];
 
@@ -67,7 +67,7 @@ buildPythonPackage rec {
     description = "Idomatic asyncio wrapper around paho-mqtt";
     homepage = "https://github.com/sbtinstruments/asyncio-mqtt";
     license = licenses.bsd3;
-    changelog = "https://github.com/sbtinstruments/asyncio-mqtt/blob/master/CHANGELOG.md";
+    changelog = "https://github.com/sbtinstruments/asyncio-mqtt/blob/v${version}/CHANGELOG.md";
     maintainers = with maintainers; [ hexa ];
   };
 }
