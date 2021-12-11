From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3.pkgs.cloudflare: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:47 +0000
Message-ID: <150251.patch.2604e7cc6b6e@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/2604e7cc6b6e02e196f3dbe735a0f57adb5afb67
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/cloudflare/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cloudflare/default.nix b/pkgs/development/python-modules/cloudflare/default.nix
index a21faa492dfe..28fd3ecc942b 100644
--- a/pkgs/development/python-modules/cloudflare/default.nix
+++ b/pkgs/development/python-modules/cloudflare/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , beautifulsoup4
 , requests
 , future
@@ -12,9 +12,11 @@ buildPythonPackage rec {
   pname = "cloudflare";
   version = "2.8.15";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1f47bd324f80e91487dea2c79be934b1dc612bcfa63e784dcf74c6a2f52a41cc";
+  src = fetchFromGitHub {
+     owner = "cloudflare";
+     repo = "python-cloudflare";
+     rev = "2.8.15";
+     sha256 = "1ygh3xh3b6600v17jfagjjxkzn6jsmrm51p1lifanl4rq4p927pr";
   };
 
   propagatedBuildInputs = [
