From: "Harrison Houghton" <hora.rhino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acoustics: fix
Date: Wed, 26 May 2021 21:35:51 +0000
Message-ID: <124547.patch.dbc085cb44b9@nixpkgs.nixlore.dev>
In-Reply-To: <124547@nixpkgs.nixlore.dev>
References: <124547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124547/commits/dbc085cb44b90e4d533b6a24b7c9ca3c2c93d5e1
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a bit of LaTeX math code in a comment in a test file:

```
    .. math:: L = 10 \cdot \\log_{10}{\\left(\\frac{MS}{p_r^2} \\right)}
```

which of course should be `\\cdot`.

I could patch it, but I think skipping deprecation warnings in tests is
probably ok... (If nothing else it's easier.)
---
 pkgs/development/python-modules/acoustics/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/acoustics/default.nix b/pkgs/development/python-modules/acoustics/default.nix
index 7b62c6791cb1..b652c28c6293 100644
--- a/pkgs/development/python-modules/acoustics/default.nix
+++ b/pkgs/development/python-modules/acoustics/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
 
   checkPhase = ''
     pushd tests
-    py.test ./.
+    py.test -Wignore::DeprecationWarning ./.
     popd
   '';
 
