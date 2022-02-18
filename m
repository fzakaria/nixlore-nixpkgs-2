From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix android prebuilt toolchains
Date: Fri, 18 Feb 2022 16:24:25 +0000
Message-ID: <160554.rc810152182@nixpkgs.nixlore.dev>
In-Reply-To: <160554.patch.2408ef3c6faa@nixpkgs.nixlore.dev>
References: <160554@nixpkgs.nixlore.dev> <160554.patch.2408ef3c6faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160554#discussion_r810152182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -21,62 +24,121 @@ let
> [...]
> +
> +      # LEGACY: get rid of gcc and g++, otherwise wrapCCWith will use them instead of clang
> +      rm -f $out/bin/${targetConfig}-gcc $out/bin/${targetConfig}-g++
> +
> +      # LEGACY: ld doesn't properly include transitive library dependencies.
> +      #         Let's use gold instead
> +      rm -f $out/bin/${targetConfig}-ld
> +      if [ -f  $out/bin/${targetConfig}-ld.gold ]; then

```suggestion
      if [[ -f  $out/bin/${targetConfig}-ld.gold ]]; then
```
[[ prevents issues around quoting.
