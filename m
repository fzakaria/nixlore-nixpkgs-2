From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tools: add desktopConfiguration option (to seed configuration into configuration.nix)
Date: Tue, 13 Oct 2020 02:27:39 +0000
Message-ID: <100199.c707445024@nixpkgs.nixlore.dev>
In-Reply-To: <100199@nixpkgs.nixlore.dev>
References: <100199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100199#issuecomment-707445024
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A solution for that, at least at the cli front, is that nixos-generate-config creates a `users.nix` to be added to the `imports` of `configuration.nix`. And maybe it can have some behavior where it prompts you for 
* `single user` `multi user` creations
* setup password on first boot or immutable users with a hashed password (we could handle the hashing ourselves)
* also add flags on the cli

The "setup password on first boot" is actually an option that a lot gui's I think could accommodate, like I think gnome-initial-setup can do it and in pantheon (maybe if I poke them in a way we could use). That's considered an "OEM type" install and it's actually the most convenient for the enduser for a single user system. Anyways, I'd want to steer from the discussion of having a graphical installer and then just focus on that issue of having a not so intuitive user creation. 

---

On that note, nixos-generate-config is an actually confusing name for the tool is it not? It doesn't actually create you a really usable configuration and you can't continue to generate your config with this tool subsequently. What could be ideal is a cli tool to **actually** generate nix configs. @mkg20001 told me about his tool that basically does exactly this https://github.com/ssd-solar/conf-tool. It has a seed, like I'm trying to do here, but it also has [templates](https://github.com/ssd-solar/conf-tool/blob/62c37d23a07126ef6fc35d25495743fcdcd09932/src/template/solaros/configuration.nix#L13) that a distributor can setup. While I enjoy this improvement I've made here, it's nothing radical like I really want that could also be fed into making a gui installer actually viable.
