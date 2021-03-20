From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: recurse into all ocamlPackages sets
Date: Sat, 20 Mar 2021 14:18:35 +0000
Message-ID: <115246.c803358708@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246#issuecomment-803358708
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too happy with the current state of this PR. It looks like what we have now should actually work, but it has the following annoyances:

* We have to maintain the whitelist
* We need to override packages exposed in `all-packages.nix` to revert the `hydraPlatforms = [];` for every package we expose or add them to the whitelist which means building them for _every_ set.
* The override doing a `mapAttrs` over the entire set is probably not good for eval time as well.

Another option I could imagine would be only adding `recurseIntoAttrs` for some sets like say >= 4.08 and gradually trying to get rid of the older sets although it seems this will require a bit of patching for some stuff we have in top level.
