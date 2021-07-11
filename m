From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idutils: fix by using latest gnulib
Date: Sun, 11 Jul 2021 20:46:22 +0000
Message-ID: <129904.rc667533404@nixpkgs.nixlore.dev>
In-Reply-To: <129904.patch.7128fc621d90@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev> <129904.patch.7128fc621d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904#discussion_r667533404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation {
>    ++ map fetchurl (import ./grub1.patches.nix)
>    ;
>  
> +  preConfigure =
> +  ''
> +    substituteInPlace ./configure.ac --replace 'AC_PREREQ(2.61)' 'AC_PREREQ(2.64)'
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace ./configure.ac --replace 'AC_PREREQ(2.61)' 'AC_PREREQ(2.64)'
  '';
```
