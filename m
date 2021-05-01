From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sat, 01 May 2021 17:04:59 +0000
Message-ID: <121391.c830662675@nixpkgs.nixlore.dev>
In-Reply-To: <121391@nixpkgs.nixlore.dev>
References: <121391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121391#issuecomment-830662675
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason I got into this in the first place was that the number of files was so high that some file systems had serious trouble with it.
But after measuring it the ratarmount version is almost 5 times slower at regenerating hackage-packages.nix.
I guess the slowness for some is just something we'll have to live with, rather than making it this much slower for everyone.


Leaving all-cabal-hashes uncompressed would mean that anyone using callHackage gets 700MB dumped into their store (filesystem compression is presumably without effect because these are tiny files), versus only the people regenerating the Haskell package set.
