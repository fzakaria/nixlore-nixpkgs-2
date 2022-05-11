From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wakeonwlan: init WoWLAN service
Date: Wed, 11 May 2022 10:45:03 +0000
Message-ID: <135063.c1123563636@nixpkgs.nixlore.dev>
In-Reply-To: <135063@nixpkgs.nixlore.dev>
References: <135063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135063#issuecomment-1123563636
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * does `networkd` have native support for `WoWLAN`?

Maybe? Example 5 [here](https://www.freedesktop.org/software/systemd/man/systemd.link.html#Examples) has WakeOnLan enabled on a wireless interface... though that's just an example. I can test on my machine and I'll report back.

> * should we add this functionality behind the `networking.interfaces.<name>` option?

That would make sense, in fact if systemd does support WoWLAN on the standard `WakeOnLan` option, then the `wakeonlan` option we have already does this, and my PR is useless :sweat_smile:.

> * should we support all the methods `iw` does?

[The current WakeOnLan option only supports the `magic` option](https://github.com/NixOS/nixpkgs/blob/40caba20b3edb204e1ac42d99e4f847ef1196417/nixos/modules/tasks/network-interfaces-scripted.nix#L64-L66), even though systemd [supports a few more](https://www.freedesktop.org/software/systemd/man/systemd.link.html#WakeOnLan=) already.

The "grammar" for some of these options might be too complicated / overkill to express in a NixOS module option anyway:
```
[net-detect [interval <in_msecs> | scan_plans [<interval_secs:iterations>*] <interval_secs>] [delay <in_secs>] [freqs <freq>+] [matches [ssid <ssid>]+]] [active [ssid <ssid>]+|passive] [randomise[=<addr>/<mask>]]] [tcp <config-file>] [patterns [offset1+]<pattern1>
```
