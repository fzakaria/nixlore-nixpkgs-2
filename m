From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-recaptcha: init at 3.0.0
Date: Tue, 20 Sep 2022 23:45:37 +0000
Message-ID: <192151.patch.22af6a3165a0@nixpkgs.nixlore.dev>
In-Reply-To: <192151@nixpkgs.nixlore.dev>
References: <192151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192151/commits/22af6a3165a03325a8acb10a7b762983bca72f8f
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-recaptcha/default.nix              | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-recaptcha/default.nix

diff --git a/pkgs/development/python-modules/django-recaptcha/default.nix b/pkgs/development/python-modules/django-recaptcha/default.nix
new file mode 100644
index 000000000000..a210d96235a1
--- /dev/null
+++ b/pkgs/development/python-modules/django-recaptcha/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, fetchurl, django }:
+
+buildPythonPackage rec {
+  pname = "django-recaptcha";
+  version = "3.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/torchbox/django-recaptcha/archive/refs/tags/${version}.tar.gz";
+    sha256 = "sha256-oHOPzGPjlE5c0GWPwlBFaPrWE/GqEHPCDCyDcoNsIOk=";
+  };
+
+  propagatedBuildInputs = [ django ];
+
+  doCheck = false; # Requires ReCaptcha account
+
+  meta = with lib; {
+    description = "Django reCAPTCHA form field/widget integration app.";
+    homepage = "https://github.com/torchbox/django-recaptcha";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 435080f826d3..617bba0ab0de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2595,6 +2595,8 @@ in {
 
   django-redis = callPackage ../development/python-modules/django-redis { };
 
+  django-recaptcha = callPackage ../development/python-modules/django-recaptcha { };
+
   django-rest-auth = callPackage ../development/python-modules/django-rest-auth { };
 
   django-rest-polymorphic = callPackage ../development/python-modules/django-rest-polymorphic { };
