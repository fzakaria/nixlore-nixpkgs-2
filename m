From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sat, 04 Sep 2021 11:44:03 +0000
Message-ID: <136107.rc702274540@nixpkgs.nixlore.dev>
In-Reply-To: <136107.rc702262278@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev> <136107.rc702262278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#discussion_r702274540
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -77,35 +77,251 @@ self: super: let
> [...]
> +    ];
> +    NIX_CFLAGS_COMPILE = "-DG_LOG_DOMAIN=\"\"\"\"";
> +  });
> +
> +  at-spi2-core = super.at-spi2-core.overrideAttrs (old: {
> +    NIX_MESON_DEPENDENCY_STATIC = true;
> +    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
> +      super.mesonShlibsToStaticHook

Would that work ?
```patch
diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index 60ab7605944..219160c66a5 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -1,13 +1,14 @@
-{ lib
+{ stdenv
+, lib
 , python3
-
+, mesonShlibsToStaticHook
 , writeTextDir
 , substituteAll
 , fetchpatch
 , installShellFiles
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (rec {
   pname = "meson";
   version = "0.57.1";
 
@@ -98,4 +99,6 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with maintainers; [ jtojnar mbe ];
     platforms = platforms.all;
   };
-}
+} // lib.optionalAttrs stdenv.hostPlatform.isStatic {
+  propagatedBuildInputs = [ mesonShlibsToStaticHook ];
+})
```
