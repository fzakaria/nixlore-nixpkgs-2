From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.urllib3: disable flaky test
Date: Mon, 08 Mar 2021 02:00:39 +0000
Message-ID: <115375.patch.0fce3c441dbc@nixpkgs.nixlore.dev>
In-Reply-To: <115375@nixpkgs.nixlore.dev>
References: <115375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115375/commits/0fce3c441dbcdca4e054be18bca79cf3afeaa4f9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urllib3/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
index c255eea04c5c..fd9f0bcbf34d 100644
--- a/pkgs/development/python-modules/urllib3/default.nix
+++ b/pkgs/development/python-modules/urllib3/default.nix
@@ -46,6 +46,11 @@ buildPythonPackage rec {
     trustme
   ];
 
+  disabledTests = [
+    # socket.timeout: _ssl.c:1108: The handshake operation timed out
+    "test_ssl_custom_validation_failure_terminates"
+  ];
+
   pythonImportsCheck = [ "urllib3" ];
 
   meta = with lib; {
