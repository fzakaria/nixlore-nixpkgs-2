From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jinja2-cli: s/python3Packages/python3.pkgs/
Date: Sat, 25 Jun 2022 01:19:33 +0000
Message-ID: <178911.patch.7be0052e2883@nixpkgs.nixlore.dev>
In-Reply-To: <178911@nixpkgs.nixlore.dev>
References: <178911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178911/commits/7be0052e28832fa89ffe4dcf380f52588acb1ae1
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Thiago Kenji Okada <thiagokokada@gmail.com>
---
 pkgs/development/tools/jinja2-cli/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/jinja2-cli/default.nix b/pkgs/development/tools/jinja2-cli/default.nix
index d15e5aecbb52..4b024a5f7881 100644
--- a/pkgs/development/tools/jinja2-cli/default.nix
+++ b/pkgs/development/tools/jinja2-cli/default.nix
@@ -1,16 +1,16 @@
-{ fetchFromGitHub, lib, python3Packages }:
+{ fetchFromGitHub, lib, python3 }:
 
-python3Packages.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "jinja2-cli";
   version = "0.8.2";
   format = "setuptools";
 
-  src = python3Packages.fetchPypi {
+  src = python3.pkgs.fetchPypi {
     inherit pname version;
     sha256 = "sha256-oWuxRUEREo4gb1aMlZOM3vW1oTmSk3j3K7jPYXnhjlA=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  propagatedBuildInputs = with python3.pkgs; [
     jinja2
     pyyaml
     toml
