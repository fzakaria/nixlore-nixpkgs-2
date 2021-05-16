From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Sun, 16 May 2021 23:04:07 +0000
Message-ID: <122374.c841890536@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-841890536
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cw789 Thanks for checking!
In my testing, the added bonus of this PR is that elixir doesn't get added to the ERL_LIBS anymore. so I think it should solve the previous problem.

@afontaine nice lib! (your link is missing the .com inside it)
- Regarding the dependencies. At some point yes, we will have to add more features to mix2nix. With the current situation the idea is to have all your dependencies in deps.nix.
- Regarding usage. in your flake, wouldn't it make sense to use
`beamDeps = lib.attrValues beamDeps;` rather than specifying dependencies manually?
- Regarding dev and test shell. I haven't found how to use this properly with flakes yet. However if you have a shell.nix file, you can pass arguments to it (strings are problematic for some reason, so I'll use a bool). for example
```
{ dev ? true, pkgs ? import <nixpkgs> { } }:

...

  shellHooks = ''
         export MIX_ENV=${if dev then "dev" else "test"}
  '';
```
and then run `nix-shell --arg dev false` then you can get into a test shell. Having a phoenix project, you also have to set the database properly in there too.
