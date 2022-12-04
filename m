From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gollum: add options for user and group of gollum process
Date: Sun, 04 Dec 2022 14:50:26 +0000
Message-ID: <203621.c1336431164@nixpkgs.nixlore.dev>
In-Reply-To: <203621@nixpkgs.nixlore.dev>
References: <203621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203621#issuecomment-1336431164
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The option for the user is named gollum, but as far as I know, the `name` options overrides this. Therefore, If I set this to my actual linux user account, no extra account would be added. But I could also just rename the `gollum` account, If, for example, I wanted the extra account but with a different name.
> 
> Maybe we should make this clearer by not using `gollum`, but I don't see a logical error here.

I am sorry I was not clear enough.

Precisely, in nixpkgs, we have patterns like this: https://cs.github.com/NixOS/nixpkgs/blob/e38618a6571c02f9dca1d06189e6d506e4aafe5c/nixos/modules/services/misc/ombi.nix?q=mkIf+%28cfg.user#L71-L79

It is easier to read because you do not have to know the implementation details of `name = xxx` in the user module.

If you can adapt this pattern to gollum, I think it will achieve what you want to do and can be merged.
