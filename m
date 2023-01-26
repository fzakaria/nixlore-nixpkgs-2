From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Thu, 26 Jan 2023 22:04:03 +0000
Message-ID: <209063.c1405730565@nixpkgs.nixlore.dev>
In-Reply-To: <209063@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#issuecomment-1405730565
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I usually diff before/after state to see the difference. It's very hard to do there.

I initially tried factoring it into multiple PRs, but ended up getting "i don't see the point of this" feedback for the parts that were not useful separately from external-bootstrap ([example](https://github.com/NixOS/nixpkgs/pull/210112#event-8233820474)).  So to avoid time being wasted on those unproductive discussions I put it all under a single PR.

If you think about it, there's really no reason for people to merge isolated parts of #209870 since none of it is useful without the whole thing.

If you want to review it in pieces it isn't hard; the major changes are in only two files:

- `pkgs/stdenv/linux/default.nix`
- `development/compilers/gcc/common/external-bootstrap.nix`

Everything else is just fixing breakage (like `emacs` `nativeComp`) and threading around new parameters.

I could make the PR smaller if it were okay to break `emacs`, but that's not okay.
