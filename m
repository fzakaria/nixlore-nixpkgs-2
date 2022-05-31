From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.taskw: 1.3.1 -> 2.0.0
Date: Tue, 31 May 2022 20:07:32 +0000
Message-ID: <175635.patch.ecc98eaef38a@nixpkgs.nixlore.dev>
In-Reply-To: <175635@nixpkgs.nixlore.dev>
References: <175635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175635/commits/ecc98eaef38a213eace33e82340bea0dbf06904d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/taskw/default.nix          | 48 ++++++++++++-------
 ...emplate-for-taskwarrior-install-path.patch |  4 +-
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 35 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/taskw/default.nix b/pkgs/development/python-modules/taskw/default.nix
index ac8a55e24d80..835bf6163e74 100644
--- a/pkgs/development/python-modules/taskw/default.nix
+++ b/pkgs/development/python-modules/taskw/default.nix
@@ -1,41 +1,53 @@
 { lib
 , buildPythonPackage
+, pythonOlder
 , fetchPypi
-, nose
-, tox
-, six
+, substituteAll
+, taskwarrior
 , python-dateutil
-, kitchen
 , pytz
-, pkgs
+, kitchen
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
-  version = "1.3.1";
+  version = "2.0.0";
   pname = "taskw";
 
+  disabled = pythonOlder "3.5";
+
+  format = "setuptools";
+
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1a68e49cac2d4f6da73c0ce554fd6f94932d95e20596f2ee44a769a28c12ba7d";
+    sha256 = "1109bdf9bde7a9b32a5007a302c878303ff65188b64225ac74a3289a4c548bdd";
   };
 
-  patches = [ ./use-template-for-taskwarrior-install-path.patch ];
-  postPatch = ''
-    substituteInPlace taskw/warrior.py \
-      --replace '@@taskwarrior@@' '${pkgs.taskwarrior}'
-  '';
+  patches = [
+    (substituteAll {
+      src = ./use-template-for-taskwarrior-install-path.patch;
+      inherit taskwarrior;
+    })
+  ];
+
+  buildInputs = [
+    taskwarrior
+  ];
 
-  # https://github.com/ralphbean/taskw/issues/98
-  doCheck = false;
+  propagatedBuildInputs = [
+    python-dateutil
+    pytz
+    kitchen
+  ];
 
-  buildInputs = [ nose pkgs.taskwarrior tox ];
-  propagatedBuildInputs = [ six python-dateutil kitchen pytz ];
+  checkInputs = [
+    pytestCheckHook
+  ];
 
   meta = with lib; {
-    homepage =  "https://github.com/ralphbean/taskw";
+    homepage = "https://github.com/ralphbean/taskw";
     description = "Python bindings for your taskwarrior database";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ pierron ];
   };
-
 }
diff --git a/pkgs/development/python-modules/taskw/use-template-for-taskwarrior-install-path.patch b/pkgs/development/python-modules/taskw/use-template-for-taskwarrior-install-path.patch
index 8c7685c9d03b..06a6ca90ba55 100644
--- a/pkgs/development/python-modules/taskw/use-template-for-taskwarrior-install-path.patch
+++ b/pkgs/development/python-modules/taskw/use-template-for-taskwarrior-install-path.patch
@@ -8,7 +8,7 @@ Date:   Sun Nov 16 15:19:38 2014 +0100
 +++ b/taskw/warrior.py
 @@ -449 +449 @@ class TaskWarriorShellout(TaskWarriorBase):
 -                'task',
-+                '@@taskwarrior@@/bin/task',
++                '@taskwarrior@/bin/task',
 @@ -553 +553 @@ class TaskWarriorShellout(TaskWarriorBase):
 -                ['task', '--version'],
-+                ['@@taskwarrior@@/bin/task', '--version'],
++                ['@taskwarrior@/bin/task', '--version'],
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a4c23948277d..92e8b66fcb24 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10180,7 +10180,9 @@ in {
 
   tasklib = callPackage ../development/python-modules/tasklib { };
 
-  taskw = callPackage ../development/python-modules/taskw { };
+  taskw = callPackage ../development/python-modules/taskw {
+    inherit (pkgs) taskwarrior;
+  };
 
   tatsu = callPackage ../development/python-modules/tatsu { };
 
