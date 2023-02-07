From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Tue, 07 Feb 2023 20:34:46 +0000
Message-ID: <215056.rc1099193115@nixpkgs.nixlore.dev>
In-Reply-To: <215056.patch.49786f55e158@nixpkgs.nixlore.dev>
References: <215056@nixpkgs.nixlore.dev> <215056.patch.49786f55e158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215056#discussion_r1099193115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
> @@ -12,15 +12,16 @@
> [...]
>    pname = "fftw-${precision}";
>    version = "3.3.10";
>  
> -  src = fetchurl {
> +  src = let inherit (finalAttrs) version; in fetchurl {
>      urls = [
>        "https://fftw.org/fftw-${version}.tar.gz"
>        "ftp://ftp.fftw.org/pub/fftw/fftw-${version}.tar.gz"

```suggestion
  src = fetchurl {
    urls = [
      "https://fftw.org/fftw-${finalAttrs.version}.tar.gz"
      "ftp://ftp.fftw.org/pub/fftw/fftw-${finalAttrs.version}.tar.gz"
```
