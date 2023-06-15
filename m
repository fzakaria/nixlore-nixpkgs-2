From: "khaser" <a-horohorin@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.lime: added import checks
Date: Thu, 15 Jun 2023 20:15:58 +0000
Message-ID: <237973.patch.e8c418cb95b7@nixpkgs.nixlore.dev>
In-Reply-To: <237973@nixpkgs.nixlore.dev>
References: <237973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237973/commits/e8c418cb95b717c54512c6902b5571d00baea540
X-GitHub-Login: khaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lime/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/lime/default.nix b/pkgs/development/python-modules/lime/default.nix
index bb5ce2b4fcc5..a3296f09c52c 100644
--- a/pkgs/development/python-modules/lime/default.nix
+++ b/pkgs/development/python-modules/lime/default.nix
@@ -43,6 +43,14 @@ buildPythonPackage rec {
     "lime/tests/test_lime_text.py"
   ];
 
+  pythonImportsCheck = [
+    "lime.exceptions"
+    "lime.explanation"
+    "lime.lime_base"
+    "lime.lime_image"
+    "lime.lime_text"
+  ];
+
   meta = with lib; {
     description = "Local Interpretable Model-Agnostic Explanations for machine learning classifiers";
     homepage = "https://github.com/marcotcr/lime";
