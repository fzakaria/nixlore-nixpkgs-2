From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Fri, 15 Sep 2023 17:10:11 +0000
Message-ID: <255086.rc1327579239@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1327331473@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1327331473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1327579239
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -7,6 +7,97 @@ with lib;
> [...]
> +              '';
> +            };
> +          };
> +
> +          config = {
> +            # We add the default outputs of the package by default.
> +            # If a specific output has been selected, we only add that one.
> +            outputs = mkOutputs (outputsFor config.package);

I don't think so because then we cannot add an output to an already included package, since it would overwrite the previously included outputs if they have lower priorities.

I wrote it like this so that we add on to the default outputs by default, and if someone really wants to override, they can do so with `mkForce`.
