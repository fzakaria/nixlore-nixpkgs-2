From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use `hostPlatform.system` in `nixos-generate-config`
Date: Sun, 11 Jun 2023 15:36:25 +0000
Message-ID: <228133.c1586216864@nixpkgs.nixlore.dev>
In-Reply-To: <228133@nixpkgs.nixlore.dev>
References: <228133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228133#issuecomment-1586216864
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tpwrules The file containing the `nixpkgs.hostPlatform` definition is documented as follows

> /etc/nixos/hardware-configuration.nix
>           This module sets NixOS configuration options based on your current hardware configuration.

My reasoning for using `hostPlatform` directly, is that `nixos-generate-config` is meant to run on the host* hardware.
So far so good, but how does `nixos-generate-config` even run on the final hardware? I've assumed that you would cross compile `nixos-generate-config`, because otherwise it can't run on the final hardware.

The previous behavior was to pull from `builtins.currentSystem` aka the `system` option in `nix.conf` or whatever Nix itself was built with. I would expect that value to coincide with `hostPlatform` as well. So I'm skeptical that reverting this PR would fix your problem.

> if there's a better source to fill in this field in a hard-coded manner.

I'm not aware of a better source than eval-time `hostPlatform` which is generally equal to the runtime nix `system` on the host, including on a cross compiled installer image (I would surely expect).

You mention an installer image. Where did that image come from? Maybe something is wrong about the image?

Or maybe it should be made a bit more clear that you're not supposed to use a `hardware-configuration.nix` generated on one machine for the configuration of a different machine. It kind of seems like that's what you're doing, and it wouldn't work well for other reasons, like wrong file system labels and driver modules.


\* (perhaps superfluously) _host_ from the GNU terminology: _build_ is where the build is performed, _host_ is where the output of the build runs, _target_ is irrelevant because a NixOS configuration is not a compiler we're compiling.
