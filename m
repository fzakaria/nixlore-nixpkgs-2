From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Tue, 13 Feb 2024 17:43:52 +0000
Message-ID: <194475.c1942087401@nixpkgs.nixlore.dev>
In-Reply-To: <194475@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#issuecomment-1942087401
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything keeping this from getting merged? It looks like the last review was almost a year ago. It's not clear which of the comments are blocking and which aren't.

I think there are no fundamental blockers, but the code here is rather tricky as it is super easy to accidentally write sth that causes infinite recursions, see https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1163692308. I hope to rebase it in the next days, but everyone is also welcome to take over this PR if they want to drive this.

I stopped regularly rebasing this PR as I wanted to wait for the pkgs-modules Nixpkgs Architectore working group, but I just saw that it was [shut down for now](https://github.com/nixpkgs-architecture/pkgs-modules/blob/758db2eb0280109c4bca81b9cdc15b2549c4726b/README.md#conclusion).

> This functionality is widely requested and we should take it over the line, either by merging this PR or https://github.com/NixOS/nixpkgs/pull/288430.

From my PoV, #288430 could be merged before this PR as it is useful as long as some Rust packages are not yet using the `finalAttrs` style.

> I'm not entirely sure of the semantics with this approach. I noticed that the examples use `overrideAttrs` — does that replace/remove the existing `overrideAttrs` functionality?

It is the regular `overrideAttrs`, this PR just enables to use the advantages that the `finalAttrs` style (#119942) brings to `overrideAttrs`, also see https://nixos.org/manual/nixpkgs/unstable/#sec-pkg-overrideAttrs.
