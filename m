From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.django-postgresql-netfields: disable pythonImportsCheck
Date: Thu, 01 Dec 2022 17:51:49 +0000
Message-ID: <203970.patch.3f12b7e27287@nixpkgs.nixlore.dev>
In-Reply-To: <203970@nixpkgs.nixlore.dev>
References: <203970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203970/commits/3f12b7e27287d65d2242d12e21adb861be41ad6c
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-postgresql-netfields/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-postgresql-netfields/default.nix b/pkgs/development/python-modules/django-postgresql-netfields/default.nix
index 657d68c1195e..5564e0f6de22 100644
--- a/pkgs/development/python-modules/django-postgresql-netfields/default.nix
+++ b/pkgs/development/python-modules/django-postgresql-netfields/default.nix
@@ -43,9 +43,10 @@ buildPythonPackage rec {
     # psycopg2
   # ];
 
-  pythonImportsCheck = [
-    "netfields"
-  ];
+  # Requires psycopg2
+  # pythonImportsCheck = [
+  #   "netfields"
+  # ];
 
   meta = with lib; {
     description = "Django PostgreSQL netfields implementation";
