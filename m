From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Mon, 15 Jan 2024 00:27:53 +0000
Message-ID: <258680.c1891131452@nixpkgs.nixlore.dev>
In-Reply-To: <258680@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#issuecomment-1891131452
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I am sorry, I have misread the paragraph. Nevertheless I am not quite sure if an additional dependency of `mutli-user.target` on `systemd-networkd.service` or `NetworkManager.service` would be needed to avoid breaking existing setups. I only speak regarding NetworkManager as this is what I am using/what I tested, but as far as I can tell it does not have any connections to the `multi-user.target` target, at least not on my machine (NixOS unstable):
```
[jzbor@x1-carbon] ~ systemctl show NetworkManager.service | grep -i want                       
Wants=network.target
WantedBy=network.target
```
Although maybe this is just the case for NetworkManager, as I have not tested networkd.

This seems to also be the way Arch does it.

I am sure you guys have a lot more knowledge about the systemd stuff, so if you think this is irrelevant or does not apply just keep on going with this great PR. Just thought I would bring this to your attention. :)
