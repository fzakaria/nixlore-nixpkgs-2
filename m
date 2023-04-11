From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.django-two-factor-auth: add optional-dependencies
Date: Tue, 11 Apr 2023 16:26:13 +0000
Message-ID: <225770.patch.a602da1b8922@nixpkgs.nixlore.dev>
In-Reply-To: <225770@nixpkgs.nixlore.dev>
References: <225770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225770/commits/a602da1b892282fa636bed6c43b883225e692e9a
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-two-factor-auth/default.nix        | 33 +++++++++++++++----
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/django-two-factor-auth/default.nix b/pkgs/development/python-modules/django-two-factor-auth/default.nix
index a9006e07da13..7ca684149800 100644
--- a/pkgs/development/python-modules/django-two-factor-auth/default.nix
+++ b/pkgs/development/python-modules/django-two-factor-auth/default.nix
@@ -5,6 +5,7 @@
 , django-otp
 , django-phonenumber-field
 , fetchFromGitHub
+, phonenumbers
 , pydantic
 , pythonOlder
 , pythonRelaxDepsHook
@@ -41,18 +42,38 @@ buildPythonPackage rec {
     django
     django-formtools
     django-otp
-    # django-otp-yubikey #Addtional Pkgs not in nixpkgs yet
     django-phonenumber-field
-    pydantic
     qrcode
-    twilio
-    webauthn
   ];
 
-  # require internet connection
+  passthru.optional-dependencies = {
+    call = [
+      twilio
+    ];
+    sms = [
+      twilio
+    ];
+    webauthn = [
+      pydantic
+      webauthn
+    ];
+    # yubikey = [
+    #   django-otp-yubikey
+    # ];
+    phonenumbers = [
+      phonenumbers
+    ];
+    # phonenumberslite = [
+    #   phonenumberslite
+    # ];
+  };
+
+  # Tests require internet connection
   doCheck = false;
 
-  pythonImportsCheck = [ "two_factor" ];
+  pythonImportsCheck = [
+    "two_factor"
+  ];
 
   meta = with lib; {
     description = "Complete Two-Factor Authentication for Django";
