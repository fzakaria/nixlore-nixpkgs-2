From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Generated factorio mods
Date: Sun, 03 Jan 2021 00:54:05 +0000
Message-ID: <89799.c753550498@nixpkgs.nixlore.dev>
In-Reply-To: <89799@nixpkgs.nixlore.dev>
References: <89799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89799#issuecomment-753550498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sha256 was a bit of a stopper to me, because the way I saw it was that I would have to mirror & sha256-hash has the entire set of mods, then furnish a binary nix cache to the end users. Maybe I was naive, or maybe hashes were completely absent from the json, but I suppose you could use whichever hashing algorithm they have now, if you can adapt the verification function.

Factorio mods use sha1.

> The other aspect is that rather than ship the mod.zip files I was creating derivations that may have involved unpacking them; I don't quite recall my reasoning on that. Maybe something to do with running the binary nix cache and having the sha256 hashes known.

The Factorio devs recommend to not unzip the mods except if you are developing them to have a fast developing cycle.

> As far as legal mirroring goes, my plan was to make a nixos module so that anyone could enable a service and have their own mirror, using their credentials. Whether they choose to disseminate that URL to friends or the public is out of our hands, but ought to be discouraged. Again though, running a mirror is far less than ideal.

Sharing Factorio mods unmodified is allowed as long as you don't proclaim that it is your work or modify them. The earlier MP versions uploaded mods quite often but I am not sure if MP still does that.

> I also had plans to parse the dependency format that the factorio mods uses to pull the proper versions as dependencies too. Simply using the HEAD of each is probably fine, in most cases.

The version ranger in there are usually out of date and I would enjoy it more if you could just track latest or a specific version. No need to parse the info.json.
