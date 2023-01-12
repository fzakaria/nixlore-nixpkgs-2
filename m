From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow overriding common.nix
Date: Thu, 12 Jan 2023 20:04:14 +0000
Message-ID: <210325.rc1068593824@nixpkgs.nixlore.dev>
In-Reply-To: <210325.patch.97c335216ddd@nixpkgs.nixlore.dev>
References: <210325@nixpkgs.nixlore.dev> <210325.patch.97c335216ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210325#discussion_r1068593824
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -14,16 +14,19 @@ let
> [...]
>  in
>  
> -callPackage ./common.nix { inherit stdenv; } {
> -    pname = "glibc" + lib.optionalString withGd "-gd";
> +(lib.makeOverridable (callPackage ./common.nix { inherit stdenv; }) {
> +  inherit withLinuxHeaders withGd;
> +  pname = "glibc" + lib.optionalString withGd "-gd";
> +}).overrideAttrs(previousAttrs: {

```patch
diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 6fc735f83c2..8cee86162a0 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -14,13 +14,10 @@ let
   ];
 in
 
-(lib.makeOverridable (callPackage ./common.nix { inherit stdenv; }) {
-  inherit withLinuxHeaders withGd;
+((callPackage ./common.nix { inherit stdenv; }) {
+  inherit withLinuxHeaders withGd profilingLibraries withLibcrypt;
   pname = "glibc" + lib.optionalString withGd "-gd";
 }).overrideAttrs(previousAttrs: {
-
-    inherit profilingLibraries withLibcrypt;
-
     # Note:
     # Things you write here override, and do not add to,
     # the values in `common.nix`.
```

`profilingLibraries withLibcrypt` are args

makeOverridable doesn't seem necessary
