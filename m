From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3.pkgs.authheaders: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:04:51 +0000
Message-ID: <150251.patch.0883976e3213@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/0883976e321312553e03c074cae378594dfb912a
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../development/python-modules/authheaders/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/authheaders/default.nix b/pkgs/development/python-modules/authheaders/default.nix
index 8593f7f4d742..1106e6ffc6e8 100644
--- a/pkgs/development/python-modules/authheaders/default.nix
+++ b/pkgs/development/python-modules/authheaders/default.nix
@@ -1,4 +1,4 @@
-{ buildPythonPackage, fetchPypi, isPy27, lib
+{ buildPythonPackage, fetchFromGitHub, isPy27, lib
 , authres, dnspython, dkimpy, ipaddress, publicsuffix2
 }:
 
@@ -6,9 +6,11 @@ buildPythonPackage rec {
   pname = "authheaders";
   version = "0.14.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "4e601b5b54080019a2f548fadf80ddf9c5538615607c7fb602936404aafe67e2";
+  src = fetchFromGitHub {
+     owner = "ValiMail";
+     repo = "authentication-headers";
+     rev = "0.14.1";
+     sha256 = "0snm0afyc55k45hgw6w98336np83l66xl2jkiz0jjabyrihh7nzs";
   };
 
   propagatedBuildInputs = [ authres dnspython dkimpy publicsuffix2 ]
