From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python310Packages.flask-mongoengine: adjust inputs
Date: Tue, 21 Feb 2023 10:20:53 +0000
Message-ID: <217484.patch.df8b681f4fd2@nixpkgs.nixlore.dev>
In-Reply-To: <217484@nixpkgs.nixlore.dev>
References: <217484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217484/commits/df8b681f4fd22832f307d42d5957694e1c63bad6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-mongoengine/default.nix         | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flask-mongoengine/default.nix b/pkgs/development/python-modules/flask-mongoengine/default.nix
index efc6f64cea07..631aaa7c621e 100644
--- a/pkgs/development/python-modules/flask-mongoengine/default.nix
+++ b/pkgs/development/python-modules/flask-mongoengine/default.nix
@@ -4,9 +4,9 @@
 , flask
 , flask-wtf
 , mongoengine
-, six
 , email-validator
 , pythonOlder
+, typing-extensions
 }:
 
 buildPythonPackage rec {
@@ -19,8 +19,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "MongoEngine";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "10g9b13ls2msnhv8j44gslrfxa2ppqz2y1xjn2a4gg4m9mdjv8b2";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-YqEtW02VvEeUsLIHLz6+V6juMtWPEIk2tLoKTUdY6YE=";
   };
 
   propagatedBuildInputs = [
@@ -28,7 +28,8 @@ buildPythonPackage rec {
     flask
     flask-wtf
     mongoengine
-    six
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    typing-extensions
   ];
 
   # Tests require working mongodb connection
