From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assert that fish configuration is enabled if any user has fish as their shell
Date: Mon, 27 Mar 2023 05:42:11 +0000
Message-ID: <211603.rc1148808456@nixpkgs.nixlore.dev>
In-Reply-To: <211603.rc1148584549@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev> <211603.rc1148584549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603#discussion_r1148808456
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -693,7 +693,20 @@ in {
> [...]
>              '';
>            }
> -        ]
> +        ] ++ (map (shell: {
> +            assertion = (user.shell == pkgs.${shell}) -> (config.programs.${shell}.enable == true);
> +            message = ''
> +              users.users.${user.name}.shell is set to ${shell}, but
> +              programs.${shell}.enable is not true. This will cause the ${shell}

The original reporting user was myself, but I broke fish :) it was pretty annoying as the login shell lost all the $PATH.
