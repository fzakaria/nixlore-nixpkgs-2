From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Fri, 07 Apr 2023 20:53:15 +0000
Message-ID: <209870.c1500635687@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1500635687
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a hack I tried to drop `--disable-bootstrap` alone locally on `gfortran` and it seems to be enough to pull `libstdc++.so` back:

```diff
--- a/pkgs/development/compilers/gcc/13/default.nix
+++ b/pkgs/development/compilers/gcc/13/default.nix
@@ -65,7 +65,7 @@ with builtins;
 let majorVersion = "13";
     version = "${majorVersion}.0.0";
     snapDate = "20230402";
-    disableBootstrap = true;
+    disableBootstrap = true && !langFortran;

     inherit (stdenv) buildPlatform hostPlatform targetPlatform;
```
