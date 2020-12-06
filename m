From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lxd: explicitly load kernel modules
Date: Sun, 06 Dec 2020 08:40:47 +0000
Message-ID: <97692.c739473137@nixpkgs.nixlore.dev>
In-Reply-To: <97692@nixpkgs.nixlore.dev>
References: <97692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97692#issuecomment-739473137
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just out of curiosity: should we load `iptables_mangle` even when `config.networking.nftables.enable` is active?

Good question. The answer is no, because iptables_mangle depends on ip_tables which is incompatible with nftables. (It appears that the nftables module has a hard check against ip_tables being loaded.) I pushed a fix.
