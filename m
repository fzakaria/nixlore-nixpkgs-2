From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.binfmt.emulatedSystems requires compiling QEMU
Date: Mon, 04 Nov 2024 09:39:22 +0000
Message-ID: <221056.c2454222836@nixpkgs.nixlore.dev>
In-Reply-To: <221056@nixpkgs.nixlore.dev>
References: <221056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221056#issuecomment-2454222836
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Luflosi I [considered this](https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1702775896) but ultimately decided that doing something about the size is not worth it. Emulating foreign CPU architectures is a heavy thing to do anyway.

* As you noted, you can override `qemu-user` with `hostCpuTargets` with a single entry. You can do this in [nixpkgs](https://github.com/NixOS/nixpkgs/blob/fe21dd5ab593b2cd974161e462b2e2b0c8e24bae/lib/systems/default.nix#L290) or in your config by setting `boot.binfmt.registrations.<name>.interpreter`. But this would need some solution for making sure that each architecture is being cached, and it also causes a lot of duplicated complication for the parts of qemu that aren't architecture-specific. That'll be especially annoying if somehow the cache doesn't apply for you.
* You can [override locally](https://github.com/jcaesar/sysflake/blob/182ca2c66ff0d1bcd4ba5f3032cca97bbb32da59/mod/binfmt.nix#L6-L11) to build one qemu-user with just the architectures you need. But that only makes sense in `--build-host`/`--target-host` situations or if you're running your own cache.
* You could make qemu a multi-output derivation, with one output for each architecture binary (and symlinks in `$out` to not break stuff). That'll fix the "compile common parts many times"-problem and caching will be easily achievable, but it'll also increase the complexity of the qemu derivation even more (and you'll need a list of all architectures in the qemu derivation, which so far was avoidable).
* You could make `boot.binfmt.preferStaticEmulators` the default, and make sure that `boot.binfmt.registrations.${system}.interpreter` ends up being set to `runCommand "qemu-${pkgs.qemu-user.version}-user-${system}" "cp ${pkgs.pkgsStatic.qemu-user}/bin/qemu-${(lib.systems.elaborate { inherit system; }).qemuArch} $out"; }`. You'd still have to worry about getting this `runCommand` cached for every architecture, but that failing would be a small problem, only forcing to download the bigger `pkgsStatic.qemu-user`.
