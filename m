From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup isn't patching binaries in `$sysroot/libexec`.
Date: Thu, 11 Aug 2022 08:14:39 +0000
Message-ID: <186052.c1211680038@nixpkgs.nixlore.dev>
In-Reply-To: <186052@nixpkgs.nixlore.dev>
References: <186052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186052#issuecomment-1211680038
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to the `rustup` installation directory, even without calling `nix-build`

The `nix-build` part isn't relevant - that's just because that code runs outside of any Nix build, `rustup` already has the necessary symlink targets in the form of `@dynamicLinker@`/`@libPath@`.

*However*, the GC root can't be per-`.rustup`, it has to be per-toolchain/component, since the `patchelf` invocation effectively "snapshots" the value every time a toolchain/component is installed (and over time one could end up with several different generations, esp. if explicit-date nightlies are used).

The use of `/nix/var/nix/gcroots` is interesting, I'm still not sure when it's *needed* - my understanding was that having symlinks to a store path *anywhere* was enough, but I suppose I may have been confused.

> but I leave this for another day as this requires more time than I want to spent now on this problem

Understandable, thanks for handling the `libexec` problem!
