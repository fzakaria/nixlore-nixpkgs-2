From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.interfaces.<name>.ipv4.routes makes network-addresses-<name>.service fail on boot
Date: Sat, 02 Nov 2024 08:51:17 +0000
Message-ID: <162260.c2452925016@nixpkgs.nixlore.dev>
In-Reply-To: <162260@nixpkgs.nixlore.dev>
References: <162260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162260#issuecomment-2452925016
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did `network-setup.service: Failed with result 'exit-code'.` just happen because of that `avahi` kill error?

It certainly looks that way. But I wasn't able to find where that code is run from. I also couldn't find any references to `network-setup-start`.
You could try executing `systemctl cat network-setup-start` and `systemctl cat network-setup` and look at the output, maybe that provides some insight.
