From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.cryptsetup: fix build
Date: Thu, 16 Dec 2021 14:08:53 +0000
Message-ID: <148948.rc770570046@nixpkgs.nixlore.dev>
In-Reply-To: <148948.patch.3b16fd4ebf92@nixpkgs.nixlore.dev>
References: <148948@nixpkgs.nixlore.dev> <148948.patch.3b16fd4ebf92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148948#discussion_r770570046
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -47,9 +54,11 @@ stdenv.mkDerivation rec {
>      "ac_cv_func_malloc_0_nonnull=yes"
>      "ac_cv_func_realloc_0_nonnull=yes"
>    ] ++
> -  lib.optionals (udev != null) [
> +  lib.optionals udevSupport [

Should this be on the previous line to match the style below?

```nix
] ++ lib.optionals udevSupport [
```
