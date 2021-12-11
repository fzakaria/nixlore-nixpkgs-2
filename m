From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3.pkgs.confight: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:58 +0000
Message-ID: <150251.patch.ebddbfa9d1c7@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/ebddbfa9d1c7a8a2067564eb79ac7412e2d89f76
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/confight/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/confight/default.nix b/pkgs/development/python-modules/confight/default.nix
index ff07a0f8b646..2fe3c472e6cc 100644
--- a/pkgs/development/python-modules/confight/default.nix
+++ b/pkgs/development/python-modules/confight/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , toml
 }:
 
@@ -8,9 +8,11 @@ buildPythonPackage rec {
   pname = "confight";
   version = "1.3.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-fJr7f9Y/zEpCedWYd04AMuhkOFqZLJOw4sDiz8SDQ/Y=";
+  src = fetchFromGitHub {
+     owner = "avature";
+     repo = "confight";
+     rev = "1.3.1";
+     sha256 = "0flqn940yxaklg1v5wl07pfvfa8bqm6iv0sqvpfl7yzai08h1lsi";
   };
 
   propagatedBuildInputs = [
