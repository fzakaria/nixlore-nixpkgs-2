From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lemmy: Support secret options"
Date: Mon, 03 Jul 2023 02:41:20 +0000
Message-ID: <241200.c1617135365@nixpkgs.nixlore.dev>
In-Reply-To: <241200@nixpkgs.nixlore.dev>
References: <241200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241200#issuecomment-1617135365
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Merging declarative NixOS configuration with out of store files is something that, afaik, we don't do anywhere else.

The first 9 results of my search for `jq` in NixOS modules yield two modules which does this: [transmission][transmission] and [invidious][invidious].

> This breaks normal purity/reproducibility guarantees offered by the NixOS module system.

Currently, secrets has to be out of store.  Many modules provide a path option to let users specify a secret which will not be put into the store.  Searching `LoadCredential` in NixOS modules gives you some examples.

I am not sure what your point is.
- Are you against merging two json files and preferring to use `utils.genJqSecretsReplacementSnippet` which I mentioned in https://github.com/NixOS/nixpkgs/pull/239713#discussion_r1243502258 ?
- Are you against managing secrets out of store?

[transmission]: https://github.com/NixOS/nixpkgs/blob/ee5cc38432031b66e7fe395b14235eeb4b2b0d6e/nixos/modules/services/torrent/transmission.nix#L288
[invidious]: https://github.com/NixOS/nixpkgs/blob/ee5cc38432031b66e7fe395b14235eeb4b2b0d6e/nixos/modules/services/web-apps/invidious.nix#L26C18-L26C34
