From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do i use iptables legacy
Date: Tue, 29 Nov 2022 09:45:32 +0000
Message-ID: <179741.c1330355202@nixpkgs.nixlore.dev>
In-Reply-To: <179741@nixpkgs.nixlore.dev>
References: <179741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179741#issuecomment-1330355202
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cilium/cilium/issues/4825 seems to be the upstream tracking issue in Cilium. The bug here is really Cilium still not having proper nftables support.

If you need to run Cilium, you probably need to give it an old iptables (as was described in https://github.com/NixOS/nixpkgs/issues/179741#issuecomment-1188796132), or get that part of `iptables-nft` fixed (which is not a NixOS issue, many distros switched to `iptables-ntf`).

`iptables-nft` is a bandaid, and userspace tools should properly support the new stuff.
NixOS (and other distros) won't stick with old iptables just because some userspace hasn't upgraded their stuff.
