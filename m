From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: 6.6.0 -> 6.8.0
Date: Mon, 18 Jan 2021 11:30:20 +0000
Message-ID: <109332.c762188934@nixpkgs.nixlore.dev>
In-Reply-To: <109332@nixpkgs.nixlore.dev>
References: <109332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109332#issuecomment-762188934
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My iptables' forward policy is DROP.  It conflicts with nftables, so nftables is not working well.

According to [1](https://www.redhat.com/en/blog/using-iptables-nft-hybrid-linux-firewall), mixing iptables and nftables is problematic.  The default firewall in NixOS is still iptables so I think other people will also be affected by problem.  We should either warn people about the problem or revert back to iptables for now.
