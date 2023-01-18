From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flask-security-too: fix compatibility with sqlalchemy
Date: Wed, 18 Jan 2023 09:46:04 +0000
Message-ID: <211364.patch.cc27945f7fe2@nixpkgs.nixlore.dev>
In-Reply-To: <211364@nixpkgs.nixlore.dev>
References: <211364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211364/commits/cc27945f7fe294744602c0bd95c8c82360190af5
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the update to sqlalchemy3, flask-security-too stoped
working. This pulls in the related patches from upstream,
since no new release has been published.

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../flask-security-too/default.nix            | 35 +++++++++++++++----
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/flask-security-too/default.nix b/pkgs/development/python-modules/flask-security-too/default.nix
index 1af60bcc6caf..cf4c5686decd 100644
--- a/pkgs/development/python-modules/flask-security-too/default.nix
+++ b/pkgs/development/python-modules/flask-security-too/default.nix
@@ -2,27 +2,28 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
+, fetchpatch
 
-# extras: babel
+  # extras: babel
 , babel
 , flask-babel
 
-# extras: common
+  # extras: common
 , bcrypt
 , bleach
 , flask-mailman
 , qrcode
 
-# extras: fsqla
+  # extras: fsqla
 , flask-sqlalchemy
 , sqlalchemy
 , sqlalchemy-utils
 
-# extras: mfa
+  # extras: mfa
 , cryptography
 , phonenumbers
 
-# propagates
+  # propagates
 , blinker
 , email-validator
 , flask
@@ -32,7 +33,7 @@
 , itsdangerous
 , passlib
 
-# tests
+  # tests
 , argon2-cffi
 , flask-mongoengine
 , mongoengine
@@ -57,6 +58,28 @@ buildPythonPackage rec {
     hash = "sha256-nSo7fdY9tiE7PnhosXh1eBfVa5l6a43XNvp6vKvrq5Y=";
   };
 
+  patches = [
+    # Fixed issues related to upcomming flask-sqlalchemy 3.0.0 release
+    (fetchpatch {
+      name = "fix-sqlalchemy.patch";
+      url = "https://github.com/Flask-Middleware/flask-security/commit/9632a0eab5d3be4280c185e7e934a57fc24057a2.patch";
+      hash = "sha256-GOFWNhB83KC9R66ZASyag33Paqv+7njGD+oRlhjxZnk=";
+    })
+    # Test fixes for Flask-SQLAlchemy 3.0
+    (fetchpatch {
+      name = "test-fixes-for-sqlalchemy.patch";
+      url = "https://github.com/Flask-Middleware/flask-security/commit/a086bf6886b483266d7c7df5742774dd1d095e7f.patch";
+      hash = "sha256-bGJWaHbJfMytfW4OmCHMn+Bk95sMUKFPQpNN67LLoRY=";
+      excludes = [ ".pre-commit-config.yaml" ];
+    })
+    # Changes for sqlalchemy 2.0.0 compatibility
+    (fetchpatch {
+      name = "fix-backwards-compatibility-for-sqlalchemy.patch";
+      url = "https://github.com/Flask-Middleware/flask-security/commit/4fcaabd90fcf3329c1f76f84fb877b35f8573ed3.patch";
+      hash = "sha256-vhdvHV8KFt6ItctoUExNjEdrhVad0Pt9Atd3lLMyUlM=";
+    })
+  ];
+
   propagatedBuildInputs = [
     blinker
     email-validator
