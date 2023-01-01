From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate modules docs to markdown
Date: Sun, 01 Jan 2023 12:54:24 +0000
Message-ID: <175586.c1368436162@nixpkgs.nixlore.dev>
In-Reply-To: <175586@nixpkgs.nixlore.dev>
References: <175586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175586#issuecomment-1368436162
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee did you have a look at the [script](https://github.com/NixOS/nixpkgs/blob/70dab2843f01e69b0a2c24f374efcf30dae275a7/nixos/lib/make-options-doc/mergeJSON.py#L187) we use in nixpkgs? It depends on Python + mistune, would that be small enough for your purposes?

I also think we should keep in mind the goal to make consumers able to use `pkgs.nixosOptionsDoc` (even for non-NixOS-specific modules) (which uses the above script to handle the MD conversion) to transform a bunch of modules into a standalone documentation snippet. As far as I can tell, the only thing left that would prevent NMD from using it (thereby removing a pile of duplicated code) is its [handling](https://gitlab.com/rycee/nmd/-/blob/master/lib/modules-doc.nix#L62-66) of declaration locations, which I've started working on in https://github.com/NixOS/nixpkgs/pull/203994 (but don't look at that PR yet, there are more things I need to think about).

+1 on strongly recommending not adding a third `adDoc` format in the wild, things are complicated enough.
