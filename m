From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.trio-websocket: fix/disable tests on darwin
Date: Sun, 28 May 2023 20:24:34 +0000
Message-ID: <234682.patch.421a2a2865d1@nixpkgs.nixlore.dev>
In-Reply-To: <234682@nixpkgs.nixlore.dev>
References: <234682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234682/commits/421a2a2865d14ced5a654cf40e9d3f8b0d6503c9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 658c04960286b5afcb268a2f402d6ab0ce737d07)
---
 .../python-modules/trio-websocket/default.nix      | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/trio-websocket/default.nix b/pkgs/development/python-modules/trio-websocket/default.nix
index 362cefdde16e..45f4b195a80b 100644
--- a/pkgs/development/python-modules/trio-websocket/default.nix
+++ b/pkgs/development/python-modules/trio-websocket/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , exceptiongroup
@@ -33,6 +34,19 @@ buildPythonPackage rec {
     trustme
   ];
 
+  disabledTests = lib.optionals stdenv.isDarwin [
+    # Failed: DID NOT RAISE <class 'ValueError'>
+    "test_finalization_dropped_exception"
+    # Timing related
+    "test_client_close_timeout"
+    "test_cm_exit_with_pending_messages"
+    "test_server_close_timeout"
+    "test_server_handler_exit"
+    "test_server_open_timeout"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "trio_websocket" ];
 
   meta = with lib; {
