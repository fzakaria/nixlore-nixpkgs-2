From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: innernet (open-source, Rust, tailscale-alternative)
Date: Tue, 14 Sep 2021 22:58:16 +0000
Message-ID: <118005.c919568831@nixpkgs.nixlore.dev>
In-Reply-To: <118005@nixpkgs.nixlore.dev>
References: <118005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118005#issuecomment-919568831
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've very recently created a declarative innernet module for myself which I may make a pull request to nixpkgs out of. It is completely declarative and requires some sort of secrets management (I'm using https://github.com/ryantm/agenix myself). Being completely declarative means that you don't really create invitations and send to people - every peer must be defined through the nixos module.

First I went down the "reimplement things from innernet in pure nix" route (like creating the database, adding peers using the sqlite cli etc) but this felt like throwing away much of the good stuff that the innernet cli provides. Instead, I opted to use the innernet tools as much as possible and only using the sqlite cli for final touch ups.

One current downside (depending on how you view it I guess) is that you shouldn't manage peers, cidrs etc via the cli tools - but you can ofc, it's just that it'll be thrown away on the next nixos-rebuild (or rather, the next restart of the innernet-server service).

I haven't tested it extensively and there are some things not supported yet (like associations which should be easy to add fully). I could also imagine that what I'm doing is somehow very dumb and turns out to be a problem somehow (eg. throwing away the db and all config on every restart of the innernet-server service).

You can find the module here: https://github.com/johnae/world/blob/main/modules/innernet.nix

If you're curious about usage you can see it here:
https://github.com/johnae/world/blob/2db0864950d37af3bd9cb5b4690234112f38fa58/hosts.toml#L28

and here for example
https://github.com/johnae/world/blob/2db0864950d37af3bd9cb5b4690234112f38fa58/hosts.toml#L142

Let me know what you think if you're testing it. Oh and the TOML is really just my preference for configuring hosts, it's not something this module depends on if you're wondering.
