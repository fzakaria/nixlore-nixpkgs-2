From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix broken seafile
Date: Sat, 09 Jul 2022 22:50:36 +0000
Message-ID: <178873.rc917316252@nixpkgs.nixlore.dev>
In-Reply-To: <178873.patch.dd8386c453df@nixpkgs.nixlore.dev>
References: <178873@nixpkgs.nixlore.dev> <178873.patch.dd8386c453df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178873#discussion_r917316252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -213,7 +215,15 @@ in {
> [...]
>            pkgMajor=$(echo "${cfg.seafilePackage.version}" | cut -d"." -f1)
>            pkgMinor=$(echo "${cfg.seafilePackage.version}" | cut -d"." -f2)
> -          if [ $installedMajor != $pkgMajor ] || [ $installedMinor != $pkgMinor ]; then
> +
> +          if [ $installedMajor == $pkgMajor ] && [ $installedMinor == $pkgMinor ]; then
> +             # do nothing
> +             true
> +          elif [ $installedMajor == 8 ] && [ $installedMinor == 0 ] && [ $pkgMajor == 9 ] && [ $pkgMinor == 0 ]; then

```suggestion
          elif [[ $installedMajor == 8 && $installedMinor == 0 && $pkgMajor == 9 && $pkgMinor == 0 ]]; then
```
