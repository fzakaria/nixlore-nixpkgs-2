From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables with flow offload referencing VLAN network interfaces starts too early
Date: Sat, 03 Jun 2023 20:16:43 +0000
Message-ID: <141802.c1575172726@nixpkgs.nixlore.dev>
In-Reply-To: <141802@nixpkgs.nixlore.dev>
References: <141802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141802#issuecomment-1575172726
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this as well with bridge and sit interfaces. I feel like instead of `Before=network-pre.target`, nftables should have `After=network-pre.target`. That's what I changed right now and it seems to work.
