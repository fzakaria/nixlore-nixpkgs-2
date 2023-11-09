From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 09 Nov 2023 10:47:06 +0000
Message-ID: <256230.c1803594313@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1803594313
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's definitely an overlap between this, `makeImpureTest`, and `__impureHostDeps` used on Darwin. All three are implemented in different layers: a pre-build-hook, a normal derivation + user interaction, and an actual special-case branch in Nix itself. There probably exists a solution that would address all three in a satisfying manner. Ideally, that solution would have to account for other possible implementations of Nix as well: so e.g. if we say pre-build-hooks are the way to go, then we need TVix to support pre-build-hooks and the extra-sandbox-paths command (well, whenever TVix implements builders). If we say that `__impureHostDeps` are to be treated by Nix specially, that also has to become a "standard" instead of an undocumented hack.

So let's keep it local for now and see how each works in the longer run. I think we can merge `__impureHostDeps` and `makeImpureTest` right away though (will require some patching either in Nix or in nixpkgs, to allow it outside darwin)
