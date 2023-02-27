From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.wagtail-factories: init at 4.0.0
Date: Mon, 27 Feb 2023 10:18:33 +0000
Message-ID: <218587.patch.61ddac6d5eb8@nixpkgs.nixlore.dev>
In-Reply-To: <218587@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587/commits/61ddac6d5eb80bac668744c5547b717a2d4e9ad7
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wagtail-factories/default.nix             | 38 +++++++++++++++++++
 .../wagtail-factories/tests.nix               | 24 ++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/wagtail-factories/default.nix
 create mode 100644 pkgs/development/python-modules/wagtail-factories/tests.nix

diff --git a/pkgs/development/python-modules/wagtail-factories/default.nix b/pkgs/development/python-modules/wagtail-factories/default.nix
new file mode 100644
index 000000000000..990fd0d8416a
--- /dev/null
+++ b/pkgs/development/python-modules/wagtail-factories/default.nix
@@ -0,0 +1,38 @@
+{ buildPythonPackage
+, callPackage
+, factory_boy
+, fetchFromGitHub
+, lib
+, wagtail
+}:
+
+buildPythonPackage rec {
+  pname = "wagtail-factories";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "wagtail";
+    rev = version;
+    sha256 = "sha256-JmFWf+TODQNsSSxYD/JYVhWc82o6rJL13j5J23r8J9A=";
+  };
+
+  propagatedBuildInputs = [
+    factory_boy
+    wagtail
+  ];
+
+  # Tests require wagtail which in turn requires wagtail-factories
+  # Note that pythonImportsCheck is not used because it requires a Django app
+  doCheck = false;
+
+  passthru.tests.wagtail-factories = callPackage ./tests.nix { };
+
+  meta = with lib; {
+    description = "Factory boy classes for wagtail";
+    homepage = "https://github.com/wagtail/wagtail-factories";
+    changelog = "https://github.com/wagtail/wagtail-factories/blob/${version}/CHANGES";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sephi ];
+  };
+}
diff --git a/pkgs/development/python-modules/wagtail-factories/tests.nix b/pkgs/development/python-modules/wagtail-factories/tests.nix
new file mode 100644
index 000000000000..b340705f2e88
--- /dev/null
+++ b/pkgs/development/python-modules/wagtail-factories/tests.nix
@@ -0,0 +1,24 @@
+{ buildPythonPackage
+, django-pattern-library
+, pytest-django
+, pytestCheckHook
+, wagtail
+, wagtail-factories
+}:
+
+buildPythonPackage {
+  pname = "wagtail-factories-tests";
+  format = "other";
+  inherit (wagtail-factories) src version;
+
+  dontBuild = true;
+  dontInstall = true;
+
+  checkInputs = [
+    django-pattern-library
+    pytestCheckHook
+    pytest-django
+    wagtail
+    wagtail-factories
+  ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a5ef33e7abb..35e98e6a906d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12397,6 +12397,8 @@ self: super: with self; {
 
   wadllib = callPackage ../development/python-modules/wadllib { };
 
+  wagtail-factories = callPackage ../development/python-modules/wagtail-factories { };
+
   waitress = callPackage ../development/python-modules/waitress { };
 
   waitress-django = callPackage ../development/python-modules/waitress-django { };
