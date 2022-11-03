From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve-ng: add to top-level packages
Date: Thu, 03 Nov 2022 11:44:16 +0000
Message-ID: <196646.c1301980815@nixpkgs.nixlore.dev>
In-Reply-To: <196646@nixpkgs.nixlore.dev>
References: <196646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196646#issuecomment-1301980815
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriella439

> I believe the issue is with `hsc2hs` itself

It doesn't look that way to me. The log suggests that `hsc2hs` invoked `clang` instead of `clang++` and the error looks like it comes from the `clang` subprocess; note the extra `error: ` prefix.

This is why I think the problem might be worked around by passing `--cc clang++`, to make `hsc2hs` call a compiler command that does accept the C++ options.
This tricked worked for Cabal when its C++ support was incomplete, so it may work for hsc2hs as well.
