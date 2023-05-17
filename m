From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docs: Reference packages directly in `allowUnfreePredicate`
Date: Wed, 17 May 2023 01:23:43 +0000
Message-ID: <232324.patch.188fe34d4745@nixpkgs.nixlore.dev>
In-Reply-To: <232324@nixpkgs.nixlore.dev>
References: <232324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232324/commits/188fe34d4745868d5b1c1bfa156306feb72ed923
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the connection from the predicate to the package explicit,
avoiding confusion when `pkg.name != pkgs."${pkg.name}".name`.

The new example demonstrates the subtle difference. To install the
Visual Studio Code package in an FHS-compatible environment, we have to
include nixpkgs' `vscode-fhs` property. But
`pkgs.vscode-fhs.name == "code"`, so `allowUnfreePredicate` ends up
looking like this:

```nix
{
  allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "code"
  ];
}
```

By linking to the package explicitly we can instead do this:

```nix
{
  allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) (map lib.getName [
    vscode-fhs
  ]);
}
```

The result is less confusing in case of package names being different
from the field name in nixpkgs.
---
 doc/using/configuration.chapter.md | 10 +++++-----
 pkgs/stdenv/generic/check-meta.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index e657cb21c295..e3e4eaaba47c 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -100,14 +100,14 @@ There are several ways to tweak how Nix handles a package which has been marked
     }
     ```
 
-    For a more useful example, try the following. This configuration only allows unfree packages named roon-server and visual studio code:
+    For a more useful example, try the following. This configuration only allows two specific unfree packages, "roon-server" and "vscode-fhs":
 
     ```nix
     {
-      allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
-        "roon-server"
-        "vscode"
-      ];
+      allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) (map lib.getName [
+        roon-server
+        vscode-fhs
+      ]);
     }
     ```
 
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 63fd00d266e4..6ae910295d8d 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -144,9 +144,9 @@ let
     ''
 
       Alternatively you can configure a predicate to allow specific packages:
-        { nixpkgs.config.${predicateConfigAttr} = pkg: builtins.elem (lib.getName pkg) [
+        { nixpkgs.config.${predicateConfigAttr} = pkg: builtins.elem (lib.getName pkg) (map lib.getName [
             "${lib.getName attrs}"
-          ];
+          ]);
         }
     '';
 
