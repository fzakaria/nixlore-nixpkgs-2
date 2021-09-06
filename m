From: "Charlie Hanley" <charles.scott.hanley+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] blink and sipclients3 deps: conform to conventional attribute order
Date: Mon, 06 Sep 2021 19:13:19 +0000
Message-ID: <136924.patch.133c3767b460@nixpkgs.nixlore.dev>
In-Reply-To: <136924@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924/commits/133c3767b460b97367922e8a6317a0200f83f99d
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python3-application/default.nix            | 4 ++--
 pkgs/development/python-modules/python3-eventlib/default.nix  | 4 ++--
 pkgs/development/python-modules/python3-gnutls/default.nix    | 4 ++--
 pkgs/development/python-modules/python3-msrplib/default.nix   | 4 ++--
 pkgs/development/python-modules/python3-otr/default.nix       | 4 ++--
 pkgs/development/python-modules/python3-sipsimple/default.nix | 4 ++--
 pkgs/development/python-modules/python3-xcaplib/default.nix   | 4 ++--
 7 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
index 386a6358df25..2d3ea31b7d09 100644
--- a/pkgs/development/python-modules/python3-application/default.nix
+++ b/pkgs/development/python-modules/python3-application/default.nix
@@ -4,6 +4,8 @@ buildPythonPackage rec {
   pname = "python3-application";
   version = "3.0.3";
 
+  disabled = !isPy3k;
+
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-application";
@@ -13,8 +15,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ zope_interface twisted ];
 
-  disabled = !isPy3k;
-
   pythonImportsCheck = [ "application" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/python3-eventlib/default.nix b/pkgs/development/python-modules/python3-eventlib/default.nix
index 3e90cd7903d7..3c2413ff5943 100644
--- a/pkgs/development/python-modules/python3-eventlib/default.nix
+++ b/pkgs/development/python-modules/python3-eventlib/default.nix
@@ -4,6 +4,8 @@ buildPythonPackage rec {
   pname = "python3-eventlib";
   version = "0.3.0";
 
+  disabled = !isPy3k;
+
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-eventlib";
@@ -13,8 +15,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ zope_interface twisted greenlet ];
 
-  disabled = !isPy3k;
-
   dontUseSetuptoolsCheck = true;
 
   pythonImportsCheck = [ "eventlib" ];
diff --git a/pkgs/development/python-modules/python3-gnutls/default.nix b/pkgs/development/python-modules/python3-gnutls/default.nix
index 629627dedef2..ffa7ac6bb6d1 100644
--- a/pkgs/development/python-modules/python3-gnutls/default.nix
+++ b/pkgs/development/python-modules/python3-gnutls/default.nix
@@ -5,6 +5,8 @@ buildPythonPackage rec {
   pname = "python3-gnutls";
   version = "3.1.9";
 
+  disabled = !isPy3k;
+
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-gnutls";
@@ -12,8 +14,6 @@ buildPythonPackage rec {
     sha256 = "sha256-18T8bAHlNERHobsspUFvSC6ulN55nrFFb5aqNwU8T00=";
   };
 
-  disabled = !isPy3k;
-
   propagatedBuildInputs = [ twisted pyopenssl service-identity ];
 
   patches = [ ./libgnutls-path.patch ];
diff --git a/pkgs/development/python-modules/python3-msrplib/default.nix b/pkgs/development/python-modules/python3-msrplib/default.nix
index 01e5f4cf4698..db2f36763b84 100644
--- a/pkgs/development/python-modules/python3-msrplib/default.nix
+++ b/pkgs/development/python-modules/python3-msrplib/default.nix
@@ -5,6 +5,8 @@ buildPythonPackage rec {
   pname = "python3-msrplib";
   version = "0.21.1";
 
+  disabled = !isPy3k;
+
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-msrplib";
@@ -12,8 +14,6 @@ buildPythonPackage rec {
     sha256 = "sha256-z0gF/oQW/h3qiCL1cFWBPK7JYzLCNAD7/dg7HfY4rig=";
   };
 
-  disabled = !isPy3k;
-
   propagatedBuildInputs = [ python3-application python3-gnutls python3-eventlib twisted zope_interface ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/python3-otr/default.nix b/pkgs/development/python-modules/python3-otr/default.nix
index bf0561d8d4a4..37f9d6e4d4bb 100644
--- a/pkgs/development/python-modules/python3-otr/default.nix
+++ b/pkgs/development/python-modules/python3-otr/default.nix
@@ -5,6 +5,8 @@ buildPythonPackage rec {
   pname = "python3-otr";
   version = "2.0.1";
 
+  disabled = !isPy3k;
+
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-otr";
@@ -12,8 +14,6 @@ buildPythonPackage rec {
     sha256 = "sha256-XsJQIRZj04TkoWIddOc0evXwNFP/IYF/z/nO7mC0aVY=";
   };
 
-  disabled = !isPy3k;
-
   propagatedBuildInputs = [ python3-application zope_interface cryptography gmpy2 ];
 
   patches = [ ./python3-otr-dep-name.patch ]; # remove if upstream PR accepted
diff --git a/pkgs/development/python-modules/python3-sipsimple/default.nix b/pkgs/development/python-modules/python3-sipsimple/default.nix
index cd33a802eb01..da40b906b9d0 100644
--- a/pkgs/development/python-modules/python3-sipsimple/default.nix
+++ b/pkgs/development/python-modules/python3-sipsimple/default.nix
@@ -20,6 +20,8 @@ in buildPythonPackage rec {
   pname = "python3-sipsimple";
   version = "5.2.6";
 
+  disabled = !isPy3k;
+
   src =
     fetchFromGitHub {
       name = pname;
@@ -100,8 +102,6 @@ in buildPythonPackage rec {
     libvpx
   ];
 
-  disabled = !isPy3k;
-
   # because a test refers to /etc/protocols
   preCheck = ''
     export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols \
diff --git a/pkgs/development/python-modules/python3-xcaplib/default.nix b/pkgs/development/python-modules/python3-xcaplib/default.nix
index 2c265b5e3ace..a037ae04ee13 100644
--- a/pkgs/development/python-modules/python3-xcaplib/default.nix
+++ b/pkgs/development/python-modules/python3-xcaplib/default.nix
@@ -5,6 +5,8 @@ buildPythonPackage rec {
   pname = "python3-xcaplib";
   version = "2.0.1";
 
+  disabled = !isPy3k;
+
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-xcaplib";
@@ -14,8 +16,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ lxml gevent python3-eventlib python3-application ];
 
-  disabled = !isPy3k;
-
   meta = with lib; {
     description = "Python XCAP client library";
     homepage = "https://github.com/AGProjects/python3-xcaplib";
