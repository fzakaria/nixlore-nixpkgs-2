From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Sat, 05 Nov 2022 16:02:23 +0000
Message-ID: <199363.rc1014653485@nixpkgs.nixlore.dev>
In-Reply-To: <199363.patch.e19a89921ef9@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.patch.e19a89921ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1014653485
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -51,7 +51,11 @@ let
> [...]
>              if isAttrs value then
>                scrubDerivations wholeName value
> -              // (optionalAttrs (isDerivation value) { outPath = "\${${wholeName}}"; })
> +              // optionalAttrs (isDerivation value) {
> +                outPath = "\${${wholeName}}";
> +                drvPath = wholeName;
> +                __pretty = _: wholeName; val = null;
> +              }

not sure this is very useful. `scrubDerivations` has kind of outlived its purpose with `mkPackageOption` and the lazy docs build, it may be better to try and remove it entirely or replace it with a stub that doesn't reconstruct the path.
