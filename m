From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Sun, 06 Nov 2022 16:30:30 +0000
Message-ID: <199363.rc1014858468@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1014653485@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1014653485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1014858468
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

that throw is pretty much what already happens for in-tree modules. in keeping with the more-or-less official deprecation policy we could emit a warning during the build for bit and turn it into an always-throw a while later.
