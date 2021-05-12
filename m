From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python3Packages.ansible-base: depend on ansible-collections
Date: Wed, 12 May 2021 02:57:02 +0000
Message-ID: <122670.patch.8112a19deb18@nixpkgs.nixlore.dev>
In-Reply-To: <122670@nixpkgs.nixlore.dev>
References: <122670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122670/commits/8112a19deb1826032b87109ff06ead2cffcbadd7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/base.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/ansible/base.nix b/pkgs/development/python-modules/ansible/base.nix
index 73785a748174..f3470f80b50f 100644
--- a/pkgs/development/python-modules/ansible/base.nix
+++ b/pkgs/development/python-modules/ansible/base.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , installShellFiles
+, ansible-collections
 , cryptography
 , jinja2
 , junit-xml
@@ -41,6 +42,8 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    # depend on ansible-collections instead of the other way around
+    ansible-collections
     # from requirements.txt
     cryptography
     jinja2
