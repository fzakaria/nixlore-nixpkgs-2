From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Mon, 10 Oct 2022 20:59:09 +0000
Message-ID: <180175.c1273814285@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-1273814285
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use NetworkManager so I wouldn't know, but in the case of systemd-networkd there are relevant options under `systemd.network.wait-online`: [`anyInterface`](https://search.nixos.org/options?channel=unstable&show=systemd.network.wait-online.anyInterface&from=0&size=50&sort=alpha_asc&type=packages&query=anyInterface) and [`ignoredInterfaces`](https://search.nixos.org/options?channel=unstable&show=systemd.network.wait-online.ignoredInterfaces&from=0&size=50&sort=alpha_asc&type=packages&query=ignoredInterfaces). I recommend at least setting the former to `true` on laptops.

> So, I'm not even sure if my `nixos-rebuild switch` does actually complete.

Warning about failed units is pretty much [the last thing](https://github.com/NixOS/nixpkgs/blob/f77a8a1df0cb83542be93f7d7ae962ab5a3ee78b/nixos/modules/system/activation/switch-to-configuration.pl#L935-L940) that the activation script does, so it's probably fine (but the failure should be fixed, of course).
