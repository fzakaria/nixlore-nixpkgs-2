From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Tue, 22 Dec 2020 07:35:49 +0000
Message-ID: <89793.c749395224@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-749395224
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tentative list of fixes:
```
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10482,7 +10482,11 @@ in

   groovy = callPackage ../development/interpreters/groovy { };

-  guile_1_8 = callPackage ../development/interpreters/guile/1.8.nix { };
+  guile_1_8 = callPackage ../development/interpreters/guile/1.8.nix {
+    buildPackages = buildPackages // {
+      stdenv = gcc9Stdenv;
+    };
+  };

   # Needed for autogen
   guile_2_0 = callPackage ../development/interpreters/guile/2.0.nix { };
```
