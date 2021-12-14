From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Tue, 14 Dec 2021 07:59:10 +0000
Message-ID: <150548.c993253921@nixpkgs.nixlore.dev>
In-Reply-To: <150548@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#issuecomment-993253921
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the intent of that is that you write your own scripts that you drop in whatever.lua.d and just call the same stuff upstream does, or, if you really need to override something, replace it with an empty file, systemd-style.

Eh it's... a haphazard mess, really. If you copy the commented-out examples and override an existing file, you slowly diverge from upstream over time. If you only insert new files, you can pretend that you're not modifying config but any config code you write implicitly depends on the objects defined/used in the config files that come before and after your new config. But yes, insertion is meant to be possible as long as you never dare to use the env vars to do things like override/add scripts or configs, at which point the file resolution and merging from /etc to /share is unreliable and completely changes/breaks.

> Also, I haven't touched the NixOS side yet because I'm trying to think of a good way to make it extensible... Any ideas?

So I agree with what was said previously, that this is a fine start and module expansion can always happen later... but I'd probably suggest starting with having nix manage only the `.conf` json files. They're relatively simple compared to the rest of wireplumber; based off of the same core pipewire and media-session's pw config, just with an additional option or two for wireplumber. That lets you specify a sequence of wireplumber configs, plugins, and scripts to load, so it'd be easy enough to point it to the upstream configs, or let users point it elsewhere. At that point it's pretty customizeable, though dealing with the lua is still just kind of left as the user's problem.

~~Unrelated, but [this might be needed](https://github.com/arcnmx/nixexprs/blob/master/modules/nixos/wireplumber.nix#L743) btw, I don't think `[Install]` sections get pulled in by `systemd.packages`?~~
EDIT: I missed that, nevermind!
