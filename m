From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Thu, 29 Sep 2022 18:22:09 +0000
Message-ID: <192667.c1262652503@nixpkgs.nixlore.dev>
In-Reply-To: <192667@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#issuecomment-1262652503
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This generally looks okay. I would like to see the addition of something like `programs.direnv.initExtra` that allows the user to specify the additional direnv snippets they're using. The way we're overriding `DIRENV_CONFIG` now makes that impossible (and so the additional snippet that I use that changes where caches are stored is not available at all with this configuration method).
 
Sounds like this will be addressed by https://github.com/NixOS/nixpkgs/pull/192667#discussion_r979811832

> I will say though that I'm not completely sure I see the need to introduce this. Direnv is somewhat explicitly a user-level tool. nix-direnv changes this user-level tool a bit to enable caching. That caching is still useful even if they're occasionally garbage collected without the user knowing.
> 
> All of this to say that the system changes are _good_ but not wholly necessary to eek out use from nix-direnv. That being said: I support this change, but I don't think such a simple approach as we see here is as useful in the general sense as @infinisil maybe hopes it'll be?

I had a bit of trouble understanding your concern, but I believe you're trying to say that the `nix.settings` are somewhat optional in this module, since they only affect GC relating to nix-direnv. And if we don't need to set `nix.settings`, the module can be entirely user-level, like a home-manager module (of which there already is one [here](https://github.com/nix-community/home-manager/blob/master/modules/programs/direnv.nix)).

Here's some arguments for why I think such a module is useful:
- It is a main feature for nix-direnv to prevent shells from being garbage-collected, see the first couple sentences of [its readme](https://github.com/nix-community/nix-direnv#nix-direnv). Users of nix-direnv expect that feature to work
- Currently if one wants to use direnv + nix-direnv and prevent GC, there is no easy way to do this in a single step. The [NixOS installation instructions](https://github.com/nix-community/nix-direnv#via-configurationnix-in-nixos) for nix-direnv require a manual step of editing `~/.direnvrc`, while the home-manager install instructions require a separate step for adding the correct `nix.conf` settings.
- Personal anecdote: When I installed my NixOS configuration onto a new machine, I was confused to find that my direnv shells were not cached with nix-direnv anymore. Turns out I manually added `~/.direnvrc` (as described in the NixOS installation guide for nix-direnv), which I of course forgot to copy to my new machine (and also every separate user). Preventing such situations is a core selling-point of NixOS.
- If a program can be configured both on a system-level (meaning for all users) and on a user-level (overriding the system-level config), then it makes sense for there to be a NixOS module, because one might want to provide a default for all users. This is also often seen with user-level systemd services provided by the system.
