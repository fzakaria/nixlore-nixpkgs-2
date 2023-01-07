From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pypy{27,38,39}: 7.3.9 -> 7.3.11
Date: Sat, 07 Jan 2023 20:35:27 +0000
Message-ID: <209100.rc1064044408@nixpkgs.nixlore.dev>
In-Reply-To: <209100.patch.aa0c474f4bf0@nixpkgs.nixlore.dev>
References: <209100@nixpkgs.nixlore.dev> <209100.patch.aa0c474f4bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209100#discussion_r1064044408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
> @@ -173,7 +173,8 @@ in with passthru; stdenv.mkDerivation rec {
>      homepage = "http://pypy.org/";
>      description = "Fast, compliant alternative implementation of the Python language (${pythonVersion})";
>      license = licenses.mit;
> -    platforms = [ "aarch64-linux" "i686-linux" "x86_64-linux" "x86_64-darwin" ];
> +    platforms = [ "aarch64-linux" "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];
> +    broken = (stdenv.isDarwin && stdenv.isAarch64);

nit
```suggestion
    broken = stdenv.isDarwin && stdenv.isAarch64;
```
