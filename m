From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] pythonPackages.urllib3: disable failing test
Date: Tue, 09 Mar 2021 16:14:34 +0000
Message-ID: <115564.patch.f942c6c5aeb9@nixpkgs.nixlore.dev>
In-Reply-To: <115564@nixpkgs.nixlore.dev>
References: <115564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115564/commits/f942c6c5aeb90796057eaff6768c2cce6344fecb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to upstream the tests can be flaky.
If others are failing also add them or disable tests.

https://github.com/urllib3/urllib3/pull/1554#issuecomment-474330880
---
 pkgs/development/python-modules/urllib3/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
index c255eea04c5c..9d19ef3a9ab3 100644
--- a/pkgs/development/python-modules/urllib3/default.nix
+++ b/pkgs/development/python-modules/urllib3/default.nix
@@ -46,6 +46,10 @@ buildPythonPackage rec {
     trustme
   ];
 
+  disabledTests = [
+    "test_connection_closed_on_read_timeout_preload_false"
+  ];
+
   pythonImportsCheck = [ "urllib3" ];
 
   meta = with lib; {
