From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: refactor zones from a list to attrset
Date: Mon, 07 Jun 2021 10:40:44 +0000
Message-ID: <121172.c855816946@nixpkgs.nixlore.dev>
In-Reply-To: <121172@nixpkgs.nixlore.dev>
References: <121172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121172#issuecomment-855816946
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Infinisil @eyJhb This doesn't seem to work for me. I'm trying to do on 21.05:
> 
> ```nix
> {
>   services.bind = {
>     enable = true;
>     zones = {
>       "nh2.me" = {
>         file = "/var/db/bind/nh2.me";
>         master = true;
>         extraConfig = "";
>       };
>     };
>   };
> }
> ```
> 
> but I get:
> 
> ```
> while evaluating 'concatMapStrings' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:31:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/networking/bind.nix:35:10:
> value is a set while a list was expected, at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:31:46
> ```
> 
> Am I using it wrong?

I am not sure what thou fault might be, the 21.05 line 35, does not seem to match anything of important. Or am I missing something?
https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/services/networking/bind.nix#L35

Can you paste output of nix-info? Also, create a issue would be better and tag this PR :)
