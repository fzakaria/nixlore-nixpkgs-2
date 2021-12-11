From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3.pkgs.delorean: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:21 +0000
Message-ID: <150251.patch.cb5c3505b54b@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/cb5c3505b54b9b7c73b59b9f4e7e2177d6620623
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/delorean/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/delorean/default.nix b/pkgs/development/python-modules/delorean/default.nix
index 3435b461d09b..a8f545302a26 100644
--- a/pkgs/development/python-modules/delorean/default.nix
+++ b/pkgs/development/python-modules/delorean/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , Babel
 , humanize
 , python-dateutil
@@ -11,9 +11,11 @@ buildPythonPackage rec {
   pname = "Delorean";
   version = "1.0.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0d31ay7yq2w7xz7m3ssk5phjbm64b2k8hmgcif22719k29p7hrzy";
+  src = fetchFromGitHub {
+     owner = "myusuf3";
+     repo = "delorean";
+     rev = "1.0.0";
+     sha256 = "01ccr453z11cfgzijcj6xq9c2jr4wa4q2qhl15a2987mx0z379r2";
   };
 
   propagatedBuildInputs = [ Babel humanize python-dateutil tzlocal ];
