From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-stubs: init at 1.12.0
Date: Wed, 07 Sep 2022 10:05:27 +0000
Message-ID: <190113.patch.06680873a1f3@nixpkgs.nixlore.dev>
In-Reply-To: <190113@nixpkgs.nixlore.dev>
References: <190113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190113/commits/06680873a1f3e84a29d2582d1fe51e1ebed9583c
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-stubs/default.nix   | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-stubs/default.nix

diff --git a/pkgs/development/python-modules/django-stubs/default.nix b/pkgs/development/python-modules/django-stubs/default.nix
new file mode 100644
index 000000000000..a03ed9aae01a
--- /dev/null
+++ b/pkgs/development/python-modules/django-stubs/default.nix
@@ -0,0 +1,38 @@
+{ buildPythonPackage
+, django
+, django-stubs-ext
+, fetchPypi
+, lib
+, mypy
+, tomli
+, types-pytz
+, types-pyyaml
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "django-stubs";
+  version = "1.12.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-6os10NpJ97LumaeRJfGUPgM0Md0RRybWZDzDXeYZIw4=";
+  };
+
+  propagatedBuildInputs = [
+    django
+    django-stubs-ext
+    mypy
+    tomli
+    types-pytz
+    types-pyyaml
+    typing-extensions
+  ];
+
+  meta = with lib; {
+    description = "PEP-484 stubs for Django";
+    homepage = "https://github.com/typeddjango/django-stubs";
+    license = licenses.mit;
+    maintainers = with maintainers; [ elohmeier ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 10326bad6ae7..d7e11dea71de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2616,6 +2616,8 @@ in {
 
   django-storages = callPackage ../development/python-modules/django-storages { };
 
+  django-stubs = callPackage ../development/python-modules/django-stubs { };
+
   django-stubs-ext = callPackage ../development/python-modules/django-stubs-ext { };
 
   django-tables2 = callPackage ../development/python-modules/django-tables2 { };
