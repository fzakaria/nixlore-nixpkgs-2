From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: allow system resolvconf implementation if available
Date: Tue, 23 Nov 2021 00:49:37 +0000
Message-ID: <139530.c976048082@nixpkgs.nixlore.dev>
In-Reply-To: <139530@nixpkgs.nixlore.dev>
References: <139530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139530#issuecomment-976048082
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that this has been reverted, which part of the general idea can still be salvaged?

I think the core insight is that the resolver is a system-wide thing. If systemd-resolved is used, then we need resolvconf from there; if flat resolv.conf files are used, probably openresolv is right, and so forth.

That all makes me think that choice of system resolver and choice of resolvconf exposed to applications go hand in hand. So, that choice should be some kind of nixos system config global, which would then influence what's first in the PATH for packages like this one. This way, wg-quick always calls a resolvconf that's wired into the choice of system resolver.
