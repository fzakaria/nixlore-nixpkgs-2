From: "Alex Wied" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django_4: fix sandboxed test failure
Date: Fri, 19 Aug 2022 05:30:59 +0000
Message-ID: <187388.patch.e25d04f9ba29@nixpkgs.nixlore.dev>
In-Reply-To: <187388@nixpkgs.nixlore.dev>
References: <187388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187388/commits/e25d04f9ba292c2b08d18785a1faf5182da7701e
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django/4.nix     |  3 +++
 .../django_4_ignore_zoneinfo_exception.patch     | 16 ++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/python-modules/django/django_4_ignore_zoneinfo_exception.patch

diff --git a/pkgs/development/python-modules/django/4.nix b/pkgs/development/python-modules/django/4.nix
index 29e45201e01a..5b1c28303dfc 100644
--- a/pkgs/development/python-modules/django/4.nix
+++ b/pkgs/development/python-modules/django/4.nix
@@ -2,6 +2,7 @@
 , stdenv
 , buildPythonPackage
 , fetchPypi
+, pythonAtLeast
 , pythonOlder
 , substituteAll
 
@@ -65,6 +66,8 @@ buildPythonPackage rec {
       gdal = gdal;
       extension = stdenv.hostPlatform.extensions.sharedLibrary;
     })
+  ] ++ lib.optionals (pythonAtLeast "3.9") [
+    ./django_4_ignore_zoneinfo_exception.patch
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/django/django_4_ignore_zoneinfo_exception.patch b/pkgs/development/python-modules/django/django_4_ignore_zoneinfo_exception.patch
new file mode 100644
index 000000000000..435a1a94a0fc
--- /dev/null
+++ b/pkgs/development/python-modules/django/django_4_ignore_zoneinfo_exception.patch
@@ -0,0 +1,16 @@
+--- a/django/conf/__init__.py	2022-08-19 00:21:44.000000000 -0400
++++ b/django/conf/__init__.py	2022-08-19 00:23:04.000000000 -0400
+@@ -229,8 +229,11 @@
+             # this file, no check happens and it's harmless.
+             zoneinfo_root = Path("/usr/share/zoneinfo")
+             zone_info_file = zoneinfo_root.joinpath(*self.TIME_ZONE.split("/"))
+-            if zoneinfo_root.exists() and not zone_info_file.exists():
+-                raise ValueError("Incorrect timezone setting: %s" % self.TIME_ZONE)
++            try:
++                if zoneinfo_root.exists() and not zone_info_file.exists():
++                    raise ValueError("Incorrect timezone setting: %s" % self.TIME_ZONE)
++            except PermissionError:
++                pass
+             # Move the time zone info into os.environ. See ticket #2315 for why
+             # we don't do this unconditionally (breaks Windows).
+             os.environ["TZ"] = self.TIME_ZONE
