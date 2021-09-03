From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add dry activation for users/groups
Date: Fri, 03 Sep 2021 15:40:22 +0000
Message-ID: <136605.rc701994008@nixpkgs.nixlore.dev>
In-Reply-To: <136605.patch.a851b4d20ee0@nixpkgs.nixlore.dev>
References: <136605@nixpkgs.nixlore.dev> <136605.patch.a851b4d20ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136605#discussion_r701994008
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -570,6 +570,12 @@ in {
>          -w ${./update-users-groups.pl} ${spec}
>        '';
>  
> +    system.dryActivationScripts.users = stringAfter [ ]

I think this is a useful feature but could this be implemented without introducing another option?
`system.activationScripts` is a module, where we could add a `.dryActivate` option or so.
Than I would set an environment variable i.e. `DRY_ACTIVATE` instead of a flag to mark an activation script as `dry-able`. Does this make sense? I think this way we would duplicate less code.
