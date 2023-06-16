From: "Leon Barrett" <Leon.Barrett@sony.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use propagatedBuildInputs for Python dependencies
Date: Fri, 16 Jun 2023 04:21:56 +0000
Message-ID: <238032.patch.936092be1a48@nixpkgs.nixlore.dev>
In-Reply-To: <238032@nixpkgs.nixlore.dev>
References: <238032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238032/commits/936092be1a48e345c289baf0812bb59b752b586b
X-GitHub-Login: leon-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I ran rpl, I got the error

```
ModuleNotFoundError: No module named 'chardet'
```

but making this change to use propagatedBuildInputs fixed it, as
described at
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#handling-dependencies-handling-dependencies
---
 pkgs/tools/text/rpl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/rpl/default.nix b/pkgs/tools/text/rpl/default.nix
index 1677e9c3f962..9f37fd260d71 100644
--- a/pkgs/tools/text/rpl/default.nix
+++ b/pkgs/tools/text/rpl/default.nix
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
     ./remove-argparse-manpage.diff # quickfix for ImportError: No module named build_manpages.build_manpages
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     #python3Packages.argparse-manpage # TODO
     python3Packages.chardet
   ];
