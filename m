From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.wagtail-localize: init at 1.5
Date: Mon, 27 Feb 2023 10:18:34 +0000
Message-ID: <218587.patch.5f25c053fabe@nixpkgs.nixlore.dev>
In-Reply-To: <218587@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587/commits/5f25c053fabe0d60aba59f34984f97a8e21a3eae
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wagtail-localize/default.nix              | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/wagtail-localize/default.nix

diff --git a/pkgs/development/python-modules/wagtail-localize/default.nix b/pkgs/development/python-modules/wagtail-localize/default.nix
new file mode 100644
index 000000000000..bff5431e1832
--- /dev/null
+++ b/pkgs/development/python-modules/wagtail-localize/default.nix
@@ -0,0 +1,59 @@
+{ buildPythonPackage
+, dj-database-url
+, django
+, django-rq
+, fetchFromGitHub
+, flit-core
+, freezegun
+, google-cloud-translate
+, lib
+, polib
+, python
+, typing-extensions
+, wagtail
+}:
+
+buildPythonPackage rec {
+  pname = "wagtail-localize";
+  version = "1.5";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "wagtail";
+    rev = "v${version}";
+    sha256 = "sha256-aNz4OoUUXWMCahMxuYBxvNWnw7Inxd5svBgwLgoirW8=";
+  };
+
+  propagatedBuildInputs = [
+    django
+    wagtail
+    polib
+    typing-extensions
+  ];
+
+  checkInputs = [
+    dj-database-url
+    django-rq
+    freezegun
+    google-cloud-translate
+  ];
+
+  nativeBuildInputs = [ flit-core ];
+
+  passthru.optional-dependencies = {
+    google = [ google-cloud-translate ];
+  };
+
+  checkPhase = ''
+    ${python.interpreter} testmanage.py test
+  '';
+
+  meta = with lib; {
+    description = "Translation plugin for Wagtail CMS";
+    homepage = "https://github.com/wagtail/wagtail-localize";
+    changelog = "https://github.com/wagtail/wagtail-localize/blob/v${version}/CHANGELOG.md";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ sephi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 35e98e6a906d..4e490d38c2a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12399,6 +12399,8 @@ self: super: with self; {
 
   wagtail-factories = callPackage ../development/python-modules/wagtail-factories { };
 
+  wagtail-localize = callPackage ../development/python-modules/wagtail-localize { };
+
   waitress = callPackage ../development/python-modules/waitress { };
 
   waitress-django = callPackage ../development/python-modules/waitress-django { };
