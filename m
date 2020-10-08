From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.importlib-metadata: return null
Date: Thu, 08 Oct 2020 08:26:37 +0000
Message-ID: <100017.patch.6b755ea16756@nixpkgs.nixlore.dev>
In-Reply-To: <100017@nixpkgs.nixlore.dev>
References: <100017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100017/commits/6b755ea16756225c71f3823f8c4397526e785dc7
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a backport, packages are discouraged not to use it
---
 .../development/python-modules/importlib-metadata/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
index edab68aa18a3..9c43b44a56e6 100644
--- a/pkgs/development/python-modules/importlib-metadata/default.nix
+++ b/pkgs/development/python-modules/importlib-metadata/default.nix
@@ -9,9 +9,11 @@
 , isPy3k
 , importlib-resources
 , packaging
+, pythonAtLeast
 }:
 
-buildPythonPackage rec {
+if pythonAtLeast "3.8" then null
+else buildPythonPackage rec {
   pname = "importlib-metadata";
   version = "1.7.0";
 
