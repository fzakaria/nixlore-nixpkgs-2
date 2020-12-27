From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch: won't trigger rebuild when args updated
Date: Sun, 27 Dec 2020 12:03:51 +0000
Message-ID: <107701.c751459624@nixpkgs.nixlore.dev>
In-Reply-To: <107701@nixpkgs.nixlore.dev>
References: <107701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107701#issuecomment-751459624
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a bug, but caused by `fetchpatch` producing a so called [fixed-output derivation](https://nixos.org/manual/nix/stable/#fixed-output-drvs).

This means the derivation is identified by its output hash rather than its inputs and therefore not rebuilt if the output hash is the same as already present in `/nix/store`.

This has several reasons:

* We need to pin the output hash of stuff fetched from the internet to prevent arbitrary stuff is injected into a derivation by someone controlling the used server.
* We avoid unnecessary rebuilds if an url changes because we switch to a different mirror or the upstream directory layout changes.
* …

The easiest workflow for situations as yours is to change the `sha256` value: You can replace the first view characters of it with `0` and the hash will still be valid, but different causing nix to try to rebuild the derivation. For some fetchers you can use specialized [`nix-prefetch-*](https://search.nixos.org/packages?channel=20.09&from=0&size=30&sort=relevance&query=nix-prefetch) tools to determine the needed hash.
