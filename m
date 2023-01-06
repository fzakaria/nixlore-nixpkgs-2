From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pypy{27,38,39}: 7.3.9 -> 7.3.11
Date: Fri, 06 Jan 2023 12:56:58 +0000
Message-ID: <209100.rc1063414822@nixpkgs.nixlore.dev>
In-Reply-To: <209100.patch.997a09e6124f@nixpkgs.nixlore.dev>
References: <209100@nixpkgs.nixlore.dev> <209100.patch.997a09e6124f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209100#discussion_r1063414822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix b/pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix
> @@ -48,24 +50,35 @@ let
> [...]
>    src = fetchurl {
> -    url = "https://downloads.python.org/pypy/pypy${pythonVersion}-v${version}-linux64.tar.bz2";
> +    url = downloadUrls.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
>      inherit sha256;
>    };
>  
> -  buildInputs = [ which ];
> +  buildInputs = deps;

```suggestion
  buildInputs = [
    bzip2
    gdbm
    sqlite
    zlib
    expat
    ncurses6
    tcl-8_5
    tk-8_5
  ];
```
now that we don't use deps anywhere anymore
