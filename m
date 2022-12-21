From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-sqlalchemy: add updateScript
Date: Wed, 21 Dec 2022 22:54:18 +0000
Message-ID: <207169.patch.bbcb89250c36@nixpkgs.nixlore.dev>
In-Reply-To: <207169@nixpkgs.nixlore.dev>
References: <207169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207169/commits/bbcb89250c36498d219b7c82fbff3518c5e5f763
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-sqlalchemy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/flask-sqlalchemy/default.nix b/pkgs/development/python-modules/flask-sqlalchemy/default.nix
index fac30ca41558..97bcc847c5f6 100644
--- a/pkgs/development/python-modules/flask-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/flask-sqlalchemy/default.nix
@@ -6,6 +6,7 @@
 , mock
 , sqlalchemy
 , pytestCheckHook
+, nix-update-script
 }:
 
 buildPythonPackage rec {
@@ -39,6 +40,10 @@ buildPythonPackage rec {
     "test_persist_selectable"
   ];
 
+  passthru.updateScript = nix-update-script {
+    attrPath = "python3Packages.flask-sqlalchemy";
+  };
+
   meta = with lib; {
     description = "SQLAlchemy extension for Flask";
     homepage = "http://flask-sqlalchemy.pocoo.org/";
