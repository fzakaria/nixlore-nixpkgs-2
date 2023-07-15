From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/46] python3.pkgs.django-scheduler: init at 0.10.1
Date: Sat, 15 Jul 2023 22:19:00 +0000
Message-ID: <243735.patch.68204b08f033@nixpkgs.nixlore.dev>
In-Reply-To: <243735@nixpkgs.nixlore.dev>
References: <243735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243735/commits/68204b08f03356828d782647a6ff9a0b012a0c38
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-bower/default.nix   | 29 +++++++++++-
 .../django-scheduler/default.nix              | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  8 +++-
 3 files changed, 79 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-scheduler/default.nix

diff --git a/pkgs/development/python-modules/django-bower/default.nix b/pkgs/development/python-modules/django-bower/default.nix
index 9e785b0227f3..387af0da2a88 100644
--- a/pkgs/development/python-modules/django-bower/default.nix
+++ b/pkgs/development/python-modules/django-bower/default.nix
@@ -2,6 +2,11 @@
 , buildPythonPackage
 , django
 , fetchFromGitHub
+, mock
+, bower
+, pytestCheckHook
+, pytest-django
+, python
 , pythonOlder
 , six
 }:
@@ -21,13 +26,33 @@ buildPythonPackage rec {
     hash = "sha256-TVsFPwdLZ6sMCbxFpMQH4DKQxAUOd8RTCzhrQaPsgf8=";
   };
 
+  postPatch = ''
+    substituteInPlace djangobower/conf.py \
+      --replace "'bower'" "'${bower}/bin/bower'"
+  '';
+
   propagatedBuildInputs = [
     django
     six
   ];
 
-  #test depricated
-  doCheck = false;
+  nativeCheckInputs = [
+    mock
+    pytestCheckHook
+    pytest-django
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+    export DJANGO_SETTINGS_MODULE=djangobower.test_settings
+  '';
+
+  disabledTests = [
+    "test_freeze"
+    "test_management_command"
+    "test_find"
+    "test_list"
+  ];
 
   meta = with lib; {
     description = "Easy way to use bower with your Django project";
diff --git a/pkgs/development/python-modules/django-scheduler/default.nix b/pkgs/development/python-modules/django-scheduler/default.nix
new file mode 100644
index 000000000000..f30bc491b43e
--- /dev/null
+++ b/pkgs/development/python-modules/django-scheduler/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, django
+, fetchFromGitHub
+, pythonOlder
+, python-dateutil
+, pytz
+, icalendar
+}:
+
+buildPythonPackage rec {
+  pname = "django-scheduler";
+  version = "0.10.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "llazzaro";
+    repo = "django-scheduler";
+    rev = "refs/tags/${version}";
+    hash = "sha256-dY2TPo15RRWrv7LheUNJSQl4d/HeptSMM/wQirRSI5w=";
+  };
+
+  propagatedBuildInputs = [
+    django
+    python-dateutil
+    pytz
+    icalendar
+  ];
+
+  #Test is depricated
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "schedule"
+  ];
+
+  meta = with lib; {
+    description = "A calendar app for Django";
+    homepage = "https://github.com/llazzaro/django-scheduler";
+    changelog = "https://github.com/llazzaro/django-scheduler/releases/tag/${version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ derdennisop ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a9d4e59a802d..a9fe85e056b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2574,7 +2574,9 @@ self: super: with self; {
 
   django-autocomplete-light = callPackage ../development/python-modules/django-autocomplete-light { };
 
-  django-bower = callPackage ../development/python-modules/django-bower { };
+  django-bower = callPackage ../development/python-modules/django-bower {
+    bower = pkgs.nodePackages.bower;
+  };
 
   django-cache-url = callPackage ../development/python-modules/django-cache-url { };
 
@@ -2695,10 +2697,12 @@ self: super: with self; {
 
   django-q = callPackage ../development/python-modules/django-q { };
 
-  django-scopes = callPackage ../development/python-modules/django-scopes { };
+  django-scheduler = callPackage ../development/python-modules/django-scheduler { };
 
   django-scim2 = callPackage ../development/python-modules/django-scim2 { };
 
+  django-scopes = callPackage ../development/python-modules/django-scopes { };
+
   djangoql = callPackage ../development/python-modules/djangoql { };
 
   django-ranged-response = callPackage ../development/python-modules/django-ranged-response { };
