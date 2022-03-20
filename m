From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.towncrier: fix run-time import error
Date: Sun, 20 Mar 2022 14:22:36 +0000
Message-ID: <164977.patch.92809de61fcf@nixpkgs.nixlore.dev>
In-Reply-To: <164977@nixpkgs.nixlore.dev>
References: <164977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164977/commits/92809de61fcf65bf64701d6d749b1fd56030ac12
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/towncrier/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/towncrier/default.nix b/pkgs/development/python-modules/towncrier/default.nix
index 83215f5e0af3..d249e1172986 100644
--- a/pkgs/development/python-modules/towncrier/default.nix
+++ b/pkgs/development/python-modules/towncrier/default.nix
@@ -7,6 +7,7 @@
 , pytestCheckHook
 , toml
 , twisted
+, setuptools
 , git # shells out to git
 }:
 
@@ -25,6 +26,7 @@ buildPythonPackage rec {
     incremental
     jinja2
     toml
+    setuptools # ModuleNotFoundError: No module named 'pkg_resources' otherwise
   ];
 
   # zope.interface collision
