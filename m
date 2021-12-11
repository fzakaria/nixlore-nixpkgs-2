From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3.pkgs.click-completion: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:38 +0000
Message-ID: <150251.patch.351eb6cf1968@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/351eb6cf1968fa7ee90619f0114cb09826bfd017
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/click-completion/default.nix        | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/click-completion/default.nix b/pkgs/development/python-modules/click-completion/default.nix
index 19fdac37615a..e279f2a39de5 100644
--- a/pkgs/development/python-modules/click-completion/default.nix
+++ b/pkgs/development/python-modules/click-completion/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, isPy3k,
+{ lib, buildPythonPackage, fetchFromGitHub, isPy3k,
   click, jinja2, shellingham, six
 }:
 
@@ -7,9 +7,11 @@ buildPythonPackage rec {
   version = "0.5.2";
   disabled = (!isPy3k);
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "5bf816b81367e638a190b6e91b50779007d14301b3f9f3145d68e3cade7bce86";
+  src = fetchFromGitHub {
+     owner = "click-contrib";
+     repo = "click-completion";
+     rev = "v0.5.2";
+     sha256 = "17wpygrbd7xfb8mrbl9v2v4vljapcjbgp787imi5cgff01r242k7";
   };
 
   propagatedBuildInputs = [ click jinja2 shellingham six ];
