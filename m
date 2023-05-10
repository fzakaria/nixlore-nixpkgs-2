From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.django-context-decorator: init at 1.5.0
Date: Wed, 10 May 2023 17:00:05 +0000
Message-ID: <231114.patch.1f5ce20dee9f@nixpkgs.nixlore.dev>
In-Reply-To: <231114@nixpkgs.nixlore.dev>
References: <231114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231114/commits/1f5ce20dee9f0ba877e0f6bd4ed2aaf263791108
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-context-decorator/default.nix      | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-context-decorator/default.nix

diff --git a/pkgs/development/python-modules/django-context-decorator/default.nix b/pkgs/development/python-modules/django-context-decorator/default.nix
new file mode 100644
index 000000000000..44d96fa9ad33
--- /dev/null
+++ b/pkgs/development/python-modules/django-context-decorator/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, django
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "django-context-decorator";
+  version = "1.5.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "rixx";
+    repo = "django-context-decorator";
+    rev = "v${version}";
+    hash = "sha256-wgVZadI+4gK9snLfy/9FgFJJHqMyxndcxXwqIkMH29k=";
+  };
+
+  pythonImportsCheck = [
+    "django_context_decorator"
+  ];
+
+  nativeCheckInputs = [
+    django
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Django @context decorator";
+    homepage = "https://github.com/rixx/django-context-decorator";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 566be5f269c5..52913bdc3968 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2628,6 +2628,8 @@ self: super: with self; {
 
   django-configurations = callPackage ../development/python-modules/django-configurations { };
 
+  django-context-decorator = callPackage ../development/python-modules/django-context-decorator { };
+
   django_contrib_comments = callPackage ../development/python-modules/django_contrib_comments { };
 
   django-cors-headers = callPackage ../development/python-modules/django-cors-headers { };
