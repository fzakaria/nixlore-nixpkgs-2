From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3.pkgs.cornice: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:59 +0000
Message-ID: <150251.patch.b4343a64917e@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/b4343a64917ea4907d92202854336e916b71adfb
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/cornice/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cornice/default.nix b/pkgs/development/python-modules/cornice/default.nix
index 793db7d5e4e4..a198b7d6e4ae 100644
--- a/pkgs/development/python-modules/cornice/default.nix
+++ b/pkgs/development/python-modules/cornice/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pyramid
 , simplejson
 , six
@@ -11,9 +11,11 @@ buildPythonPackage rec {
   pname = "cornice";
   version = "6.0.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "532485ed53cae81ef476aaf4cc7c2e0208749ad1959119c46efefdeea5546eba";
+  src = fetchFromGitHub {
+     owner = "mozilla-services";
+     repo = "cornice";
+     rev = "6.0.0";
+     sha256 = "14n8n7adxhigybbdam5lsnz4j6rrblxiwanl6fwxbi6jk0d7an2n";
   };
 
   propagatedBuildInputs = [ pyramid simplejson six venusian ];
