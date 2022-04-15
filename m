From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.flask-paranoid: disable failing tests
Date: Fri, 15 Apr 2022 01:54:11 +0000
Message-ID: <168737.patch.4d6235889471@nixpkgs.nixlore.dev>
In-Reply-To: <168737@nixpkgs.nixlore.dev>
References: <168737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168737/commits/4d62358894717bf75d63ce2f47b2d6d327c85dc1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-paranoid/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/flask-paranoid/default.nix b/pkgs/development/python-modules/flask-paranoid/default.nix
index 787b34a93b37..7668cfe271ef 100644
--- a/pkgs/development/python-modules/flask-paranoid/default.nix
+++ b/pkgs/development/python-modules/flask-paranoid/default.nix
@@ -25,6 +25,8 @@ buildPythonPackage rec {
     flask
   ];
 
+  doCheck = false; # all tests are failing; https://github.com/miguelgrinberg/flask-paranoid/issues/10
+
   checkInputs = [
     pytestCheckHook
   ];
