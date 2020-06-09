From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Generated factorio mods
Date: Tue, 09 Jun 2020 22:11:42 +0000
Message-ID: <89799.c641608839@nixpkgs.nixlore.dev>
In-Reply-To: <89799@nixpkgs.nixlore.dev>
References: <89799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89799#issuecomment-641608839
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I committed 80% of the important stuff to that mods.nix and functions.nix that are in the master branch of nixpkgs. Anything beyond that was a tangled mess, which is part of the reason I abandoned the effort.

I maybe asked for sha256, but didn't follow up on it. If you post in the right forum it should get the lead dev's attention, they are pretty good at watching for requests.

I think the best solution is to provide users with the means to turn the JSON they can fetch with their credentials into a mods.nix that they can pull form, e.g. run `nix-shell -p factorio --run 'factorio-build-modlist > /home/user/mods.nix`, then in their configuration.nix: `services.factorio.mods = with (import /home/user/mods.nix); [ modName-1.2 othermod-2.0 modWhoseVersionIWantTheNewestOf ];`


### ( What follows is historical stuff I typed out that doesn't really matter anymore )

Sha256 was a bit of a stopper to me, because the way I saw it was that I would have to mirror & sha256-hash has the entire set of mods, then furnish a binary nix cache to the end users. Maybe I was naive, or maybe hashes were completely absent from the json, but I suppose you could use whichever hashing algorithm they have now, if you can adapt the verification function.

The other aspect is that rather than ship the mod.zip files I was creating derivations that may have involved unpacking them; I don't quite recall my reasoning on that. Maybe something to do with running the binary nix cache and having the sha256 hashes known.

As far as legal mirroring goes, my plan was to make a nixos module so that anyone could enable a service and have their own mirror, using their credentials. Whether they choose to disseminate that URL to friends or the public is out of our hands, but ought to be discouraged. Again though, running a mirror is far less than ideal.

I also had plans to parse the dependency format that the factorio mods uses to pull the proper versions as dependencies too. Simply using the HEAD of each is probably fine, in most cases.
