From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: init package and module at 0.22.1
Date: Sun, 22 Oct 2023 22:33:03 +0000
Message-ID: <258030.rc1367980357@nixpkgs.nixlore.dev>
In-Reply-To: <258030.patch.fceab39de220@nixpkgs.nixlore.dev>
References: <258030@nixpkgs.nixlore.dev> <258030.patch.fceab39de220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258030#discussion_r1367980357
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,95 @@
> [...]
> +        description = "User account under which stash runs.";
> +      };
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = "stash";
> +        description = "Group under which stash runs.";
> +      };

Assuming `dataDir` is only used for the three mentioned purposes, I would recommend replacing it with always using `StateDirectory`. That would make it easier to also remove the `user` and `group`, and use `DynamicUser` instead.
