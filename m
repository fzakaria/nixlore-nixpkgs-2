From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bugfix: python-babel tests fail when not UTC around Eastern Daylight time
Date: Sun, 19 Mar 2023 12:58:25 +0000
Message-ID: <222013.patch.8ca53a51406d@nixpkgs.nixlore.dev>
In-Reply-To: <222013@nixpkgs.nixlore.dev>
References: <222013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222013/commits/8ca53a51406d8a1ca3e4995b2a326f0864759d2c
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/babel/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/babel/default.nix b/pkgs/development/python-modules/babel/default.nix
index 09fb69a7658e..9ba622b1adbe 100644
--- a/pkgs/development/python-modules/babel/default.nix
+++ b/pkgs/development/python-modules/babel/default.nix
@@ -13,7 +13,16 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = lib.optional (pythonOlder "3.9") pytz;
 
-  nativeCheckInputs = [ pytestCheckHook freezegun ];
+  nativeCheckInputs = [ pytestCheckHook freezegun pytz ];
+
+  preCheck = ''
+    export TZ="UTC"
+  '';
+
+  disabledTests = [
+    # https://github.com/python-babel/babel/issues/988
+    "test_format_time"
+  ];
 
   meta = with lib; {
     homepage = "https://babel.pocoo.org/";
