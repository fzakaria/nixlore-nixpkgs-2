From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix broken seafile
Date: Sat, 09 Jul 2022 22:50:03 +0000
Message-ID: <178873.rc917316228@nixpkgs.nixlore.dev>
In-Reply-To: <178873.patch.dd8386c453df@nixpkgs.nixlore.dev>
References: <178873@nixpkgs.nixlore.dev> <178873.patch.dd8386c453df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178873#discussion_r917316228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -213,7 +215,15 @@ in {
>            installedMinor=$(cat "${seafRoot}/server-setup" | cut -d"-" -f1 | cut -d"." -f2)
>            pkgMajor=$(echo "${cfg.seafilePackage.version}" | cut -d"." -f1)
>            pkgMinor=$(echo "${cfg.seafilePackage.version}" | cut -d"." -f2)
> -          if [ $installedMajor != $pkgMajor ] || [ $installedMinor != $pkgMinor ]; then
> +
> +          if [ $installedMajor == $pkgMajor ] && [ $installedMinor == $pkgMinor ]; then

```suggestion
          if [[ $installedMajor == $pkgMajor && $installedMinor == $pkgMinor ]]; then
```
== should be undefined in [ ... ]
