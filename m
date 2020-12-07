From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] packages.json: more subsets
Date: Mon, 07 Dec 2020 11:38:29 +0000
Message-ID: <102509.c739864078@nixpkgs.nixlore.dev>
In-Reply-To: <102509@nixpkgs.nixlore.dev>
References: <102509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102509#issuecomment-739864078
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>adds a list that would need to be maintained

True but I feel like we kind of need a list like this. There is no source for what's a set of packages under `pkgs` and what isn't. Not good for discoverability; neither automated nor manual.

As @garbas [mentioned](https://github.com/NixOS/nixpkgs/pull/105857#issuecomment-739838002) though, ideally this would be resolved at the root: Perhaps such a list should be the very place in which package subsets are defined.

What if we moved packages subsets out of `all-packages`, into a new "subsets.nix" and then combined back into the current `pkgs` structure for example? (+ perhaps a new `pkgs.subsets`)

> Even after the selections there are some items that are not sets of installable packages

It'd be better if it was 100% clean of course but having sets with things other than packages in them isn't actually an issue because non-derivations are simply skipped in the JSON generation.
