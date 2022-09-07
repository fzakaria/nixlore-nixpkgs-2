From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-stubs-ext: init at 0.5.0
Date: Wed, 07 Sep 2022 10:05:26 +0000
Message-ID: <190113.patch.26a727ef4441@nixpkgs.nixlore.dev>
In-Reply-To: <190113@nixpkgs.nixlore.dev>
References: <190113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190113/commits/26a727ef4441d4bdbaa5d9bc4ebdaec19797df66
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-stubs-ext/default.nix              | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-stubs-ext/default.nix

diff --git a/pkgs/development/python-modules/django-stubs-ext/default.nix b/pkgs/development/python-modules/django-stubs-ext/default.nix
new file mode 100644
index 000000000000..883e979b1d37
--- /dev/null
+++ b/pkgs/development/python-modules/django-stubs-ext/default.nix
@@ -0,0 +1,23 @@
+{ buildPythonPackage, django, fetchPypi, lib, typing-extensions }:
+
+buildPythonPackage rec {
+  pname = "django-stubs-ext";
+  version = "0.5.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-m9dBg3arALf4jW1Wvp/s6Fv6DHw0isYhFV+k16kRRvI=";
+  };
+
+  # setup.cfg tries to pull in nonexistent LICENSE.txt file
+  postPatch = "rm setup.cfg";
+
+  propagatedBuildInputs = [ django typing-extensions ];
+
+  meta = with lib; {
+    description = "Extensions and monkey-patching for django-stubs";
+    homepage = "https://github.com/typeddjango/django-stubs";
+    license = licenses.mit;
+    maintainers = with maintainers; [ elohmeier ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03eb188e0730..10326bad6ae7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2616,6 +2616,8 @@ in {
 
   django-storages = callPackage ../development/python-modules/django-storages { };
 
+  django-stubs-ext = callPackage ../development/python-modules/django-stubs-ext { };
+
   django-tables2 = callPackage ../development/python-modules/django-tables2 { };
 
   django_tagging = callPackage ../development/python-modules/django_tagging { };
