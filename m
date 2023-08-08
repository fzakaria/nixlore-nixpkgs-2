From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt: init at 1.2.3
Date: Tue, 08 Aug 2023 09:24:30 +0000
Message-ID: <247714.c1669248371@nixpkgs.nixlore.dev>
In-Reply-To: <247714@nixpkgs.nixlore.dev>
References: <247714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247714#issuecomment-1669248371
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Usually, similarly to e.g `gcc9Stdenv` and other versions of stdenvs, the natural thing to do is to have a global `zig0_11Hook` that both packages use. It'd be nice to do that treewide, even in a separate PR.

Also, since there are ~20 packages using zig all togehter in Nixpkgs, I think you should make `zig_0_11` the default `zig`, and override the packages that really have no choice but to use an older zig inside them - use `zig0_10Hook` _inside_ the package, and not in the `callPackage`. This way, package maintainers will notice their package uses an old version of zig, and will hopefully ask upstream for latest zig support.

If you are willing to work on that, I'd be happy to help you.
