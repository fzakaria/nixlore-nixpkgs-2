From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siril: fix build with glib-2.68 dependency
Date: Thu, 13 May 2021 18:32:10 +0000
Message-ID: <122874.rc632017858@nixpkgs.nixlore.dev>
In-Reply-To: <122874.patch.cddcc922a013@nixpkgs.nixlore.dev>
References: <122874@nixpkgs.nixlore.dev> <122874.patch.cddcc922a013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122874#discussion_r632017858
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/siril/default.nix b/pkgs/applications/science/astronomy/siril/default.nix
> @@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
>      sha256 = "0h3slgpj6zdc0rwmyr9zb0vgf53283hpwb7h26skdswmggsk90i5";
>    };
>  
> +  patches = [
> +    # Backport fix for broken build on glib-2.68
> +    ./glib-fix.patch

```suggestion
    (fetchpatch {
      url = "https://gitlab.com/free-astro/siril/-/commit/d319fceca5b00f156e1c5e3512d3ac1f41beb16a.diff";
      sha256 = "00lq9wq8z48ly3hmkgzfqbdjaxr0hzyl2qwbj45bdnxfwqragh5m";
    })
```
