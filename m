From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pypy{27,38,39}: 7.3.9 -> 7.3.11
Date: Sat, 07 Jan 2023 20:36:04 +0000
Message-ID: <209100.rc1064044482@nixpkgs.nixlore.dev>
In-Reply-To: <209100.patch.997a09e6124f@nixpkgs.nixlore.dev>
References: <209100@nixpkgs.nixlore.dev> <209100.patch.997a09e6124f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209100#discussion_r1064044482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix b/pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix
> @@ -46,55 +48,70 @@ let
> [...]
> +        @rpath/lib${executable}-c.dylib \
> +        $out/lib/lib${executable}-c.dylib \
> +        $out/bin/${executable}
>    '';
>  
> -  doInstallCheck = true;
> +  # Native libraries are not working in darwin
> +  doInstallCheck = (!stdenv.isDarwin);

```suggestion
  doInstallCheck = !stdenv.isDarwin;
```
nit
