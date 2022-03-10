From: "Pascal-Vtx" <Pascal-Vtx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXD is not using nftables
Date: Thu, 10 Mar 2022 17:30:01 +0000
Message-ID: <163565.c1064316810@nixpkgs.nixlore.dev>
In-Reply-To: <163565@nixpkgs.nixlore.dev>
References: <163565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163565#issuecomment-1064316810
X-GitHub-Login: Pascal-Vtx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But,  there is also an issue when iptables is using nf_tables and LXD not using nftables .

In the xtables driver of LXD , the file  `/proc/self/net/ip_tables_names`  is used in one function (iptablesClear)  . That proc file depends on the presence of some iptable_  kernel modules but they are never loaded when using `iptables` (only when using `iptables-legacy`). So, LXD can create some rules in some tables (like the 'nat' table) but will never clean them because the tables are not listed in ` /proc/self/net/ip_tables_names` .

A workaround in that case could be to always load the iptables modules (at least iptable_nat and iptable_filter)
