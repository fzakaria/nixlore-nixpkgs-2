From: "Gauvain 'GovanifY' Roussel-Tarbouriech" <gauvain@govanify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/43] jinja2: fix dependencies
Date: Wed, 26 Aug 2020 15:06:24 +0000
Message-ID: <96381.patch.e2ec55a16452@nixpkgs.nixlore.dev>
In-Reply-To: <96381@nixpkgs.nixlore.dev>
References: <96381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96381/commits/e2ec55a1645254327d9564519fa7440c1c9ca147
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jinja2/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jinja2/default.nix b/pkgs/development/python-modules/jinja2/default.nix
index 42e45d162bab..598ad278842f 100644
--- a/pkgs/development/python-modules/jinja2/default.nix
+++ b/pkgs/development/python-modules/jinja2/default.nix
@@ -3,7 +3,8 @@
 , isPy3k
 , fetchPypi
 , pytest
-, markupsafe }:
+, markupsafe
+, setuptools }:
 
 buildPythonPackage rec {
   pname = "Jinja2";
@@ -15,7 +16,7 @@ buildPythonPackage rec {
   };
 
   checkInputs = [ pytest ];
-  propagatedBuildInputs = [ markupsafe ];
+  propagatedBuildInputs = [ markupsafe setuptools ];
 
   # Multiple tests run out of stack space on 32bit systems with python2.
   # See https://github.com/pallets/jinja/issues/1158
