From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-rest-swagger: init at 2.2.0
Date: Tue, 09 May 2023 14:48:28 +0000
Message-ID: <230886.patch.747eed952f7b@nixpkgs.nixlore.dev>
In-Reply-To: <230886@nixpkgs.nixlore.dev>
References: <230886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230886/commits/747eed952f7b544b88c2dc54d6880fa0a5e3ccb2
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-rest-swagger/default.nix           | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-rest-swagger/default.nix

diff --git a/pkgs/development/python-modules/django-rest-swagger/default.nix b/pkgs/development/python-modules/django-rest-swagger/default.nix
new file mode 100644
index 000000000000..f165df0dc446
--- /dev/null
+++ b/pkgs/development/python-modules/django-rest-swagger/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, coreapi
+, openapi-codec
+, simplejson
+, django
+, djangorestframework
+, pytest-django
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "django-rest-swagger";
+  version = "2.2.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "marcgibbons";
+    repo = pname;
+    rev = version;
+    hash = "sha256-G1cdk4pClHunrr6+4QDvSzx0UrBWa2t97E24PLCrm4s=";
+  };
+
+  propagatedBuildInputs = [
+    coreapi
+    openapi-codec
+    simplejson
+    django
+    djangorestframework
+  ];
+
+  nativeCheckInputs = [
+    pytest-django
+    pytestCheckHook
+  ];
+
+  env.DJANGO_SETTINGS_MODULE = "tests.settings";
+  disabledTests = [
+    # fails with TypeError: unhashable type: 'list'
+    "test_get_auth_urls"
+    # these three fail with TypeError: _asdict() must return a dict, not MagicMock
+    "test_openapi_spec_is_added_to_context"
+    "test_set_context_sets_auth_urls"
+    "test_set_context_use_session_auth"
+  ];
+
+  pythonImportsCheck = [ "rest_framework_swagger" ];
+
+  meta = with lib; {
+    description = "Swagger Documentation Generator for Django REST Frameworks";
+    homepage = "https://github.com/marcgibbons/django-rest-swagger";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ s1341 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba9dda97ce0d..44505b573d01 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2775,6 +2775,8 @@ self: super: with self; {
 
   django-rest-registration = callPackage ../development/python-modules/django-rest-registration { };
 
+  django-rest-swagger = callPackage ../development/python-modules/django-rest-swagger { };
+
   django-rq = callPackage ../development/python-modules/django-rq { };
 
   djangorestframework = callPackage ../development/python-modules/djangorestframework { };
