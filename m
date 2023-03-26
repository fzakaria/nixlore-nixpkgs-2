From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assert that fish configuration is enabled if any user has fish as their shell
Date: Sun, 26 Mar 2023 15:56:14 +0000
Message-ID: <211603.rc1148584549@nixpkgs.nixlore.dev>
In-Reply-To: <211603.patch.631b7f6f882b@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev> <211603.patch.631b7f6f882b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603#discussion_r1148584549
X-GitHub-Login: marcusramberg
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

Maybe include "in your nixos configuration" here to clarify that it's not enough to enable your shell from home manager? (Although I'm curious if this assertion is fixing real world problems. Was a lot of users reporting problems with having shell set but it not being enabled?
