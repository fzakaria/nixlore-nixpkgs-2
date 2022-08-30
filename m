From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix glibc locales on cross endian
Date: Tue, 30 Aug 2022 15:35:45 +0000
Message-ID: <188381.rc958639343@nixpkgs.nixlore.dev>
In-Reply-To: <188381.patch.81c37edce4ce@nixpkgs.nixlore.dev>
References: <188381@nixpkgs.nixlore.dev> <188381.patch.81c37edce4ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188381#discussion_r958639343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
> @@ -19,19 +19,27 @@ callPackage ./common.nix { inherit stdenv; } {
> [...]
>    # <prefix>/<path-to-glibc>/lib/locale/locale-archive.  So we use
> -  # $TMPDIR as a prefix, meaning that the locale-archive is placed in
> -  # $TMPDIR/nix/store/...-glibc-.../lib/locale/locale-archive.
> -  buildPhase =
> -    ''
> -      mkdir -p $TMPDIR/"${buildPackages.glibc.out}/lib/locale"
> +  # /tmp as a prefix, meaning that the locale-archive is placed in
> +  # /tmp/nix/store/...-glibc-.../lib/locale/locale-archive.

```suggestion
```
