From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Wed, 15 Jul 2020 21:28:08 +0000
Message-ID: <92936.c659022059@nixpkgs.nixlore.dev>
In-Reply-To: <92936@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#issuecomment-659022059
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I pushed another update. I've pulled in the systemd unit from [FiloSottile/yubikey-agent#43](https://github.com/FiloSottile/yubikey-agent/pull/43) but the relative path trick gave me the error: `Executable "yubikey-agent" not found in path "/nix/store/zzr1p57r1ii6y0gm7kycid0gkw1hskp3-systemd-245.6/bin/"` so I still need to substitute the nix store path into it.

Yeah, this is expected.`systemd` luckily doesn't pick up things from `$PATH` when setting just a binary name in `ExecStart=` but looks up from paths baked into systemd.

On NixOS, we [set](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/0018-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch) this to [`$systemd/bin`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/default.nix#L68) for reproducibility.

> I have removed baking in pinentry to PATH, except on macOS where we bake in pinentry_mac since there's no other choice.

Is there not a native pinentry provided in `$PATH`?

> I still haven't come up with a solution to reusing the gpg-agent pinentry selection (see [#92936 (comment)](https://github.com/NixOS/nixpkgs/pull/92936#discussion_r454628056)).

Yeah, this is still somewhat pending. I'd probably prefer moving pinentry selection into a module both used from the gnupg module and this module over duplicating it…
