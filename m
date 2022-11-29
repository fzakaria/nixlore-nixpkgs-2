From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: build with enableMail again
Date: Tue, 29 Nov 2022 14:17:15 +0000
Message-ID: <203530.c1330717411@nixpkgs.nixlore.dev>
In-Reply-To: <203530@nixpkgs.nixlore.dev>
References: <203530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203530#issuecomment-1330717411
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To have smartd include the hostname in notifications, it just needs access to the `hostname` command. For that, I think it's better to add `pkgs.nettools` or `pkgs.coreutils` to `scriptpath`. Also, `pkgs.inetutils` should probably be removed as I'm guessing that's also there for `hostname`.

https://github.com/smartmontools/smartmontools/blob/476ec9db47ee459971ee5d25ff0ed10da0c01a81/smartmontools/smartd_warning.sh.in#L70
https://github.com/smartmontools/smartmontools/blob/34653e284d6c18a7cc214a35104902c09ea34364/smartmontools/configure.ac#L615

Setting `enableMail` to `true` increased the package closure size by roughly 20 times the last time I checked, so I think it's more preferable to keep it `false` considering that it doesn't add features not present in the NixOS module.

> Note that instead of hardcoding --with-scriptpath= to a set of Nix store paths, we could use --with-scriptpath=no and let smartd inherit $PATH from the environment.

I'm slightly concerned about this leading to unpredictable behavior, considering that the `PATH` varies even more depending on context in Nix / NixOS systems than it does on FHS systems.
