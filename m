From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python310Packages.flask-mongoengine: disable on unsupported Python releases
Date: Tue, 21 Feb 2023 10:20:52 +0000
Message-ID: <217484.patch.ad9e4df440aa@nixpkgs.nixlore.dev>
In-Reply-To: <217484@nixpkgs.nixlore.dev>
References: <217484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217484/commits/ad9e4df440aa9bc388131593af142becadd53a76
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-mongoengine/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/flask-mongoengine/default.nix b/pkgs/development/python-modules/flask-mongoengine/default.nix
index 6a9598166c1c..efc6f64cea07 100644
--- a/pkgs/development/python-modules/flask-mongoengine/default.nix
+++ b/pkgs/development/python-modules/flask-mongoengine/default.nix
@@ -6,11 +6,15 @@
 , mongoengine
 , six
 , email-validator
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "flask-mongoengine";
   version = "1.0.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "MongoEngine";
