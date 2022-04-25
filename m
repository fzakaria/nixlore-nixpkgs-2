From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/networkd: reimplement useDHCP in a sensible way
Date: Mon, 25 Apr 2022 16:28:32 +0000
Message-ID: <167327.c1108788697@nixpkgs.nixlore.dev>
In-Reply-To: <167327@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327#issuecomment-1108788697
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it still makes sense to generate config for known interfaces in order to reduce the impact of the wait-online issue.

I haven't used scripted networking in quite a while, but doesn't that hang if an interface from `networking.interfaces` is not available? THis is e.g. an issue if I have plugged in a smartphone for USB tethering, run `nixos-generate-config`, the tethering-eth iface is part of `hardware-configuration.nix`. When I plug it off and reboot, it potentially hangs, correct? See for instance https://github.com/NixOS/nixpkgs/issues/107908.

If we already go down that route, `networking.useDHCP = true;` in `nixos-generate-config` is IMHO the more sensible default. If somebody knows their network well-enough they can still apply some customizations.
