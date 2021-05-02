From: "jess-sch" <jess-sch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nftables: Allow use with iptables
Date: Sun, 02 May 2021 18:40:16 +0000
Message-ID: <121517.c830852813@nixpkgs.nixlore.dev>
In-Reply-To: <121517@nixpkgs.nixlore.dev>
References: <121517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121517#issuecomment-830852813
X-GitHub-Login: jess-sch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir would it be okay to just remove the checkScript (even if the assertion stays)? That way, the user would still be picking one firewall only, but at least nftables wouldn't randomly fail to update just because some application thought it would be a good idea to load iptables.

The current way leads to a security issue, by the way: if the nftables service doesn't start on boot (because of that checkScript), all traffic will be accepted. I think it's much better to block too much (because both are running) than to block too little (because some service happened to start shortly before nftables and so nftables refused to set up its rules).
