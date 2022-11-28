From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine, winetricks: add updateScript
Date: Mon, 28 Nov 2022 00:09:26 +0000
Message-ID: <201917.rc1033036348@nixpkgs.nixlore.dev>
In-Reply-To: <201917.patch.729486a6670f@nixpkgs.nixlore.dev>
References: <201917@nixpkgs.nixlore.dev> <201917.patch.729486a6670f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201917#discussion_r1033036348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -42,6 +50,25 @@ in rec {
> [...]
> +      ${updateScriptPreamble}
> +      major=''${UPDATE_NIX_OLD_VERSION%.*}
> +      latest_stable=$(get_latest_wine_version "$major.0")
> +      latest_gecko=$(get_latest_lib_version wine-gecko)
> +    '' +
> +      # Can't use autobump on stable because we don't want the path
> +      # <source/7.0/wine-7.0.tar.xz> to become <source/7.0.1/wine-7.0.1.tar.xz>.
> +    ''

```suggestion

    # Can't use autobump on stable because we don't want the path
    # <source/7.0/wine-7.0.tar.xz> to become <source/7.0.1/wine-7.0.1.tar.xz>.
```
