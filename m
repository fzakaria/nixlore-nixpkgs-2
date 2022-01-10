From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/unittest2/default.nix
Date: Mon, 10 Jan 2022 08:39:34 +0000
Message-ID: <154264.patch.846e43abc43c@nixpkgs.nixlore.dev>
In-Reply-To: <154264@nixpkgs.nixlore.dev>
References: <154264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154264/commits/846e43abc43c1bc006fe67cf92022133ca3d28f0
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/unittest2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/unittest2/default.nix b/pkgs/development/python-modules/unittest2/default.nix
index 9e1ee4e3382d..d1d59c04c1fb 100644
--- a/pkgs/development/python-modules/unittest2/default.nix
+++ b/pkgs/development/python-modules/unittest2/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   # Python 3.10. `unittest2` is a compatability package between Python 2 and 3,
   # but it's relevance is dwinding as `python2Packages` is getting phased out
   # anyhow.
-  disabled = !(pythonOlder "3.10");
+  disabled = pythonAtLeast "3.10";
 
   src = fetchPypi {
     inherit pname version;
