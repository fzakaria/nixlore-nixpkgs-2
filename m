From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sat, 14 Jan 2023 23:26:43 +0000
Message-ID: <209870.c1382961288@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1382961288
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased.

Latest push adds a `checksum` output to `gcc`; comparing that output to a third rebuild of `gcc` is all that gcc "stage" 3 does.  One hitch is that because we are now doing gcc-stage2 and gcc-stage3 in separate derivations, I need to find a way to run `nuke-references` on the `.o` and `.a` files that are used to compute the checksum, *before* the checksum is computed.  The checksum is computed before linking so that it will still be useful even if the linker is nondeterministic.

I think that's the only remaining obstacle.
