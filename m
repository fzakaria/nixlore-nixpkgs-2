From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer doesn't update nixpkgs flake input correctly
Date: Wed, 07 Dec 2022 15:27:39 +0000
Message-ID: <204292.c1341133644@nixpkgs.nixlore.dev>
In-Reply-To: <204292@nixpkgs.nixlore.dev>
References: <204292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204292#issuecomment-1341133644
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Let's defer a removal from Nix to https://github.com/NixOS/nix/issues/7422**

We can discuss how Nixpkgs/NixOS do / do not use the registry here.

> > I vote for removing the flake registry
> 
> That wouldn't work

Let's continue this in the nix issue, where I've watered it down to removing the system registry.

> > Its interface is far less intuitive and discoverable compared to nix-channel.

> I strongly disagree with this.

Clearly the system registry and nix-channel were cut from the same cloth. Which one is worse is subjective, but they're both bad.

> The underlying issue here is that the flake template defaults to nixpkgs and not nixos-unstable or nixos-stable.
>

This wouldn't solve the issue that the installer's system flake registry tries to solve. If the installer doesn't specify anything in its flake registry, the installer and `nix flake lock` / ` update` would behave predictably.

At that point, what would be the purpose of even having a registry entry?

> TLDR: it should be the system flake controlling the content of the system wide flake registry, not the other way around.

It would still be an implicit magical override that makes the `nixpkgs` flakeref behave unpredictably.

> And the flake inputs should be explicitly specified in the template,

I agree, but this again makes the flake registry useless, and it doesn't force "correct" use.
