From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig 0.10.1: SIGILL on SSE4a instruction insertq
Date: Thu, 09 Feb 2023 04:18:13 +0000
Message-ID: <214356.c1423607171@nixpkgs.nixlore.dev>
In-Reply-To: <214356@nixpkgs.nixlore.dev>
References: <214356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214356#issuecomment-1423607171
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, I'm away at [a conference](https://systemsdistributed.com/) and do not have time to give this issue my full and complete attention, but I wanted to note that upstream is willing to add a feature or enhancement to make this situation easier for Nix, as well as other package distributions, to deal with.

In particular we have this upstream issue: https://github.com/ziglang/zig/issues/14281
It is focused a bit on trying to make sure the language package manager will not interfere with system package manager, but perhaps it is also related to helping make sure the desired target triple is used (baseline in this case).

Perhaps, for example, it could be a flag passed to `zig build` that nix always provides, that would change the default target to baseline instead of host. Something like `--system-distribution-mode`. My idea behind this flag would be that it disallows impurities of any kind - networking, host target information, or anything of the sort. This way, instead of a patch that tricks Zig into doing something useful, instead Nix could communicate to Zig what it wants, and Zig could fully and intentionally cooperate.

Let us discuss this possible feature, if it is amenable, and then I will go implement it upstream.
