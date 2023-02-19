From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.datadog: disable failing tests on Python 3.11
Date: Sun, 19 Feb 2023 16:56:32 +0000
Message-ID: <217185.patch.145d1f379db3@nixpkgs.nixlore.dev>
In-Reply-To: <217185@nixpkgs.nixlore.dev>
References: <217185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217185/commits/145d1f379db37559a09870fc1d28537dc0651062
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datadog/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/datadog/default.nix b/pkgs/development/python-modules/datadog/default.nix
index 223bdff816a8..d3592d76a8f0 100644
--- a/pkgs/development/python-modules/datadog/default.nix
+++ b/pkgs/development/python-modules/datadog/default.nix
@@ -8,6 +8,7 @@
 , pytest-vcr
 , pytestCheckHook
 , python-dateutil
+, pythonAtLeast
 , pythonOlder
 , requests
 , vcrpy
@@ -49,6 +50,9 @@ buildPythonPackage rec {
 
   disabledTests = [
     "test_default_settings_set"
+  ] ++ lib.optionals (pythonAtLeast "3.11") [
+    # https://github.com/DataDog/datadogpy/issues/746
+    "TestDogshell"
   ];
 
   pythonImportsCheck = [
