From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Mon, 07 Nov 2022 19:50:06 +0000
Message-ID: <189099.rc1015836287@nixpkgs.nixlore.dev>
In-Reply-To: <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
References: <189099@nixpkgs.nixlore.dev> <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099#discussion_r1015836287
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -4,53 +4,55 @@ with lib;
> [...]
> -      )
> -    ) + ''
> -      ${pkgs.dconf}/bin/dconf update $out/db
> -    '';
> -  };
> +
> +  asFileDb = val:
> +    let db = with builtins;

We are slowly phasing out `with` statement in GNOME module and package expressions, since it makes it harder to reason about where do attributes come from.

Please do not introduce new ones and instead use full attribute path where not too noisy, or appropriately scoped `let inherit` otherwise:

https://github.com/NixOS/nixpkgs/blob/52f9de5b39a22c86899d6e35c68ac7fab42dbb98/nixos/modules/services/desktops/gnome/gnome-browser-connector.nix#L4
