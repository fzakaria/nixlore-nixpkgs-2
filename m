From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 17:03:45 +0000
Message-ID: <149532.rc771844750@nixpkgs.nixlore.dev>
In-Reply-To: <149532.rc771843883@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.rc771843883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771844750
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

ah, think i misunderstood. yeah, we can totally use `$nixosPath/modules/misc/eval-cacheable-options.nix` instead!
