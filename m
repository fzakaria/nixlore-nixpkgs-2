From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Fri, 29 Oct 2021 19:44:00 +0000
Message-ID: <143272.c955005775@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-955005775
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice that the env var `TZDIR` is somehow missing for `plasmashell`. I run `plasmashell --replace` with `TZDIR` correctly set, and the clock widget just works. Running it with empty `TZDIR` reproduces the same broken clock.

I checked that `startplasma-wayland`, `kwin_wayland_wrapper` have `TZDIR`, but `kwin_wayland`, `startplasma-waylandsession` and `plasmashell` don't. Since `startplasma-wayland` is the session entrance started by `sddm` (so it's not `sddm`'s fault), we can know the envvar somehow gets dropped during the plasma starting chain.

EDIT:
Another issue is that, we used to be able to workaround the clock issue by `systemdBoot`. But after #139657, as I mentioned in https://github.com/NixOS/nixpkgs/pull/139657#issuecomment-950325378, `systemdBoot=true` and the option `runUsingSystemd` **DO NOT** work anymore. Session is now always booted without systemd.
