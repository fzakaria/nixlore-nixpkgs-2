From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 16:58:55 +0000
Message-ID: <149532.rc771844324@nixpkgs.nixlore.dev>
In-Reply-To: <149532.rc771843883@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.rc771843883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771844324
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -36,6 +60,43 @@ let
> [...]
> +            --eval --json --strict \
> +            --argstr libPath "$libPath" \
> +            --argstr pkgsLibPath "$pkgsLibPath" \
> +            --argstr nixosPath "$nixosPath" \
> +            --arg modules "[ $modules ]" \
> +            --argstr stateVersion "${options.system.stateVersion.default}" \
> +            --argstr release "${config.system.nixos.release}" \
> +            ${./eval-cacheable-options.nix} > $out \

nope, that's *much* more expensive than the many small adds this does. :( would be nice if there was a way to tell nix to reuse an existing store path, much like it does for derivations.
