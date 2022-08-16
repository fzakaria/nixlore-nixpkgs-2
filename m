From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python310Packages.bugwarrior: Enable more tests
Date: Tue, 16 Aug 2022 08:45:45 +0000
Message-ID: <186915.patch.21aad1fc30b3@nixpkgs.nixlore.dev>
In-Reply-To: <186915@nixpkgs.nixlore.dev>
References: <186915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186915/commits/21aad1fc30b32dfc6063cdb74a5164e2c4652c17
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bugwarrior/default.nix     | 59 ++++++++++++++++---
 1 file changed, 52 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
index 9beb8e9239ff..613e0e8ffdce 100644
--- a/pkgs/development/python-modules/bugwarrior/default.nix
+++ b/pkgs/development/python-modules/bugwarrior/default.nix
@@ -1,6 +1,29 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder, setuptools
-, twiggy, requests, offtrac, bugzilla, taskw, python-dateutil, pytz, keyring, six
-, jinja2, pycurl, dogpile-cache, lockfile, click, pyxdg, future, jira }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, setuptools
+, twiggy
+, requests
+, offtrac
+, bugzilla
+, taskw
+, python-dateutil
+, pytz
+, keyring
+, six
+, jinja2
+, pycurl
+, dogpile-cache
+, lockfile
+, click
+, pyxdg
+, future
+, jira
+, pytestCheckHook
+, responses
+, megaplan
+}:
 
 buildPythonPackage rec {
   pname = "bugwarrior";
@@ -13,13 +36,35 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
+    bugzilla
+    click
+    dogpile-cache
+    future
+    jinja2
+    jira
+    keyring
+    lockfile
+    offtrac
+    pycurl
+    python-dateutil
+    pytz
+    pyxdg
+    requests
     setuptools
-    twiggy requests offtrac bugzilla taskw python-dateutil pytz keyring six
-    jinja2 pycurl dogpile-cache lockfile click pyxdg future jira
+    six
+    taskw
+    twiggy
   ];
 
-  # for the moment oauth2client <4.0.0 and megaplan>=1.4 are missing for running the test suite.
-  doCheck = false;
+  checkInputs = [
+    megaplan
+    pytestCheckHook
+    responses
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d);
+  '';
 
   meta = with lib; {
     homepage = "https://github.com/ralphbean/bugwarrior";
