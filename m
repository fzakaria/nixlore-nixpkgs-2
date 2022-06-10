From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.fastapi-mail: relax fastapi constraint
Date: Fri, 10 Jun 2022 12:19:20 +0000
Message-ID: <177171.patch.ce67d25d41c0@nixpkgs.nixlore.dev>
In-Reply-To: <177171@nixpkgs.nixlore.dev>
References: <177171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177171/commits/ce67d25d41c0a05fa4c34b73126f367e682b2db3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastapi-mail/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fastapi-mail/default.nix b/pkgs/development/python-modules/fastapi-mail/default.nix
index 4396ed47f35c..44fe4a508748 100644
--- a/pkgs/development/python-modules/fastapi-mail/default.nix
+++ b/pkgs/development/python-modules/fastapi-mail/default.nix
@@ -33,6 +33,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
+      --replace 'fastapi = "^0.75.0"' 'fastapi = "*"' \
       --replace 'httpx = "^0.22.0"' 'httpx = "*"'
   '';
 
