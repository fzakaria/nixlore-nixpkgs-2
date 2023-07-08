From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sat, 08 Jul 2023 01:46:00 +0000
Message-ID: <240982.c1626421175@nixpkgs.nixlore.dev>
In-Reply-To: <240982@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#issuecomment-1626421175
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be an assert to prevent multi-instances to share the same name, i.e. siit.default / nat64.default should not be possible because of the state problem.

I feel like Jool has some strange bugs wrt to debug logging & race conditions or whatever.

Maybe documentation should make it clear that Jool will never make NAT64 work locally because of the usage of `dst_output` for sending packets, preventing to act on packets before POSTROUTING chain.

Also, it's not clear what is the compatibility with `nftables`.
