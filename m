From: "Dmitry Shachnev" <mitya57@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dropbox: Re-add setuptools to propagatedBuildInputs
Date: Wed, 08 Jun 2022 14:49:52 +0000
Message-ID: <176913.patch.48275dbd5617@nixpkgs.nixlore.dev>
In-Reply-To: <176913@nixpkgs.nixlore.dev>
References: <176913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176913/commits/48275dbd5617b55d98f6def9792b3ee95bcf6664
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was removed in #170289, however dropbox/session.py still imports
pkg_resources, which is part of setuptools.
---
 pkgs/development/python-modules/dropbox/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dropbox/default.nix b/pkgs/development/python-modules/dropbox/default.nix
index e321c110a6bd..ccc531380ff0 100644
--- a/pkgs/development/python-modules/dropbox/default.nix
+++ b/pkgs/development/python-modules/dropbox/default.nix
@@ -3,6 +3,7 @@
 , pythonOlder
 , fetchFromGitHub
 , requests
+, setuptools
 , six
 , stone
 , mock
@@ -28,6 +29,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     requests
+    setuptools
     six
     stone
   ];
