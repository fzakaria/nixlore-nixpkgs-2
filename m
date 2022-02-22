From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot see iptables masquerade rule set by systemd since 21.11
Date: Tue, 22 Feb 2022 18:09:10 +0000
Message-ID: <156041.c1048073297@nixpkgs.nixlore.dev>
In-Reply-To: <156041@nixpkgs.nixlore.dev>
References: <156041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156041#issuecomment-1048073297
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `networking.nftables` only supports defining all rules exclusively, which doesn't play very nicely together with other things invoking iptables, or managing rules by themselves (like networkd `IPMasquerade=yes`, libvirt and other programs invoking iptables).

Maybe that module needs a bit of a re-vamp - with https://github.com/NixOS/nixpkgs/pull/81172 merged we might want to configure most of what the module was doing, except managing the ruleset by default. However, that's a bit offtopic from the original issue.
