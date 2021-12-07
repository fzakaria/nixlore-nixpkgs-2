From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2Packages.jinja2: fix tests
Date: Tue, 07 Dec 2021 10:47:05 +0000
Message-ID: <149332.patch.68de7f60b96a@nixpkgs.nixlore.dev>
In-Reply-To: <149332@nixpkgs.nixlore.dev>
References: <149332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149332/commits/68de7f60b96af2a1c1b0f8aa990bdefaac7e4db6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
```
INTERNALERROR> _OptionError: unknown warning category: 'ResourceWarning'
```

(cherry picked from commit 23188a5f00dfdc2ff17606fcc5b21531f9569fb2)
---
 pkgs/development/python-modules/jinja2/2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jinja2/2.nix b/pkgs/development/python-modules/jinja2/2.nix
index 153aebcc818e..3cdf83a74db9 100644
--- a/pkgs/development/python-modules/jinja2/2.nix
+++ b/pkgs/development/python-modules/jinja2/2.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   doCheck = !stdenv.is32bit || isPy3k;
 
   checkPhase = ''
-    pytest -v tests -W ignore::ResourceWarning -W ignore::DeprecationWarning
+    pytest -v tests -W ignore::DeprecationWarning
   '';
 
   meta = with lib; {
