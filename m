From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] NixOS `networking.nat`: only port-forward traffic destined for externalIP
Date: Fri, 08 Sep 2023 22:28:58 +0000
Message-ID: <254025.c1712297822@nixpkgs.nixlore.dev>
In-Reply-To: <254025@nixpkgs.nixlore.dev>
References: <254025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254025#issuecomment-1712297822
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually not sure we want to change the existing semantics. The documentation for [`networking.nat.externalIP`](https://search.nixos.org/options?channel=unstable&show=networking.nat.externalIP) and [`networking.nat.externalIPv6`](https://search.nixos.org/options?channel=unstable&show=networking.nat.externalIPv6) imply they are intended for "outbound" SNAT, not "inbound" DNAT.

Given the existing semantics, I think you'd have to resort to `networking.nat.extraCommands` to do what you want.

If I understand correctly, this change as is would break IPv6 port forwards when `networking.nat.enableIPv6 = true` and `networking.nat.externalIP != null`.
The `mkSetupNat` function is used to generate NAT rules for both IPv4 and IPv6 but this uses `networking.nat.externalIP` for both

If we do make this change then I think we need to also update the [nftables implementation](https://github.com/NixOS/nixpkgs/blob/57a0c58e728a28bc21eed85055eac9724a08f69a/nixos/modules/services/networking/nat-nftables.nix#L82) to match
