From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networkmanager: default firewallBackend to nftables, remove firewallBackend
Date: Mon, 18 Sep 2023 12:28:12 +0000
Message-ID: <240918.c1723307847@nixpkgs.nixlore.dev>
In-Reply-To: <240918@nixpkgs.nixlore.dev>
References: <240918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240918#issuecomment-1723307847
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think people can still opt out of nftables by overwriting the `iptables` binary to the legacy one. At least the example in `networking.firewall.package` mentions it as an example. This is probably not tested at all, and not sure if it's worthwhile putting in that work still.

I'd probably just remove the `networking.networkmanager.firewallBackend`option entirely, and keep the autodetection code in NetworkManager itself.
