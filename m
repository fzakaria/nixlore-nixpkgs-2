From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3.pkgs.click-spinner: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:42 +0000
Message-ID: <150251.patch.5833969b7fb4@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/5833969b7fb41beb966f22433af89d23538ed035
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/click-spinner/default.nix           | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/click-spinner/default.nix b/pkgs/development/python-modules/click-spinner/default.nix
index e0d862ab1310..c600f1ea8b59 100644
--- a/pkgs/development/python-modules/click-spinner/default.nix
+++ b/pkgs/development/python-modules/click-spinner/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , click
 , six
 , pytestCheckHook
@@ -10,9 +10,11 @@ buildPythonPackage rec {
   pname = "click-spinner";
   version = "0.1.10";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "h+rPnXKYlzol12Fe9X1Hgq6/kTpTK7pLKKN+Nm6XXa8=";
+  src = fetchFromGitHub {
+     owner = "click-contrib";
+     repo = "click-spinner";
+     rev = "v0.1.10";
+     sha256 = "1b8fm9c0zldx0q0br8vqmrln3bk4by4q8lqjmvgih51x83lcd42y";
   };
 
   checkInputs = [
