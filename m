From: "DarthPJB" <DarthPJB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Per-user packages fail to install with altered user.name
Date: Wed, 23 Dec 2020 17:33:37 +0000
Message-ID: <107353.c750401081@nixpkgs.nixlore.dev>
In-Reply-To: <107353@nixpkgs.nixlore.dev>
References: <107353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107353#issuecomment-750401081
X-GitHub-Login: DarthPJB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>    name = mkOption {
>         type = types.str;
>         apply = x: assert (builtins.stringLength x < 32 || abort "Username '${x}' is longer than 31 characters which is not allowed!"); x;
>         description = ''
>           The name of the user account. If undefined, the name of the
>           attribute set will be used.
>         '';
>       };
> ```
>
> The offending code is here.
> in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/users-groups.nix
>
> it may fix if it this instead of $HOME to it's set to users.users.foo.name !!!!!!!!!!!!!!!!!!!!
>
> ```
> environment.profiles = [
>   "$HOME/.nix-profile"
>   "/etc/profiles/per-user/${name}"
> ];
> ```
>
> however getting this ${user) into scope is tricky... will require some nix foo..

Thank you Nixinator, I have been up against my head with this, I'm pretty green to nix.

I'll go about testing a patch shortly :+1:
