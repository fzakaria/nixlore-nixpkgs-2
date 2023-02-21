From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python310Packages.flask-mongoengine: add optional-dependencies
Date: Tue, 21 Feb 2023 10:20:56 +0000
Message-ID: <217484.patch.f0b8704f2983@nixpkgs.nixlore.dev>
In-Reply-To: <217484@nixpkgs.nixlore.dev>
References: <217484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217484/commits/f0b8704f29830ec118520fe35c6c9e8e88bdfb48
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-mongoengine/default.nix               | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-mongoengine/default.nix b/pkgs/development/python-modules/flask-mongoengine/default.nix
index 631aaa7c621e..21003b9f9296 100644
--- a/pkgs/development/python-modules/flask-mongoengine/default.nix
+++ b/pkgs/development/python-modules/flask-mongoengine/default.nix
@@ -1,12 +1,14 @@
 { lib
 , buildPythonPackage
+, email-validator
 , fetchFromGitHub
 , flask
 , flask-wtf
+, markupsafe
 , mongoengine
-, email-validator
 , pythonOlder
 , typing-extensions
+, wtforms
 }:
 
 buildPythonPackage rec {
@@ -32,6 +34,19 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  passthru.optional-dependencies = {
+    wtf = [
+      flask-wtf
+      wtforms
+    ] ++ wtforms.optional-dependencies.email;
+    # toolbar = [
+    #   flask-debugtoolbar
+    # ];
+    legacy = [
+      markupsafe
+    ];
+  };
+
   # Tests require working mongodb connection
   doCheck = false;
 
