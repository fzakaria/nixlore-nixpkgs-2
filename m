From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-hcaptcha: init at 0.2.0
Date: Tue, 03 May 2022 15:17:37 +0000
Message-ID: <171405.patch.9b66787cbf89@nixpkgs.nixlore.dev>
In-Reply-To: <171405@nixpkgs.nixlore.dev>
References: <171405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171405/commits/9b66787cbf89037ceb74025bbed793853f7ef1d1
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-hcaptcha/default.nix               | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-hcaptcha/default.nix

diff --git a/pkgs/development/python-modules/django-hcaptcha/default.nix b/pkgs/development/python-modules/django-hcaptcha/default.nix
new file mode 100644
index 000000000000..b146d6df2d0c
--- /dev/null
+++ b/pkgs/development/python-modules/django-hcaptcha/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi, django, isPy27 }:
+
+buildPythonPackage rec {
+  pname = "django-hCaptcha";
+  version = "0.2.0";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "06kcrcm24q21k6anhbc5wkhn3ky5488k09gqfan6ay691jprwldj";
+  };
+
+  # Requires hCaptcha credentials
+  doCheck = false;
+
+  propagatedBuildInputs = [ django ];
+
+  meta = with lib; {
+    description = "Provides a simple way to protect your django forms using hCaptcha.";
+    homepage = "https://github.com/AndrejZbin/django-hcaptcha";
+    maintainers = with maintainers; [ mrmebelman ];
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5fc08d1d688a..889f97135e35 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2555,6 +2555,8 @@ in {
 
   django-haystack = callPackage ../development/python-modules/django-haystack { };
 
+  django-hcaptcha = callPackage ../development/python-modules/django-hcaptcha { };
+
   django-health-check = callPackage ../development/python-modules/django-health-check { };
 
   django_hijack_admin = callPackage ../development/python-modules/django-hijack-admin { };
