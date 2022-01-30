From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent dhcpcd update breaks dhcpcd if Graphene's hardened_malloc is used
Date: Sun, 30 Jan 2022 18:01:56 +0000
Message-ID: <151696.c1025196367@nixpkgs.nixlore.dev>
In-Reply-To: <151696@nixpkgs.nixlore.dev>
References: <151696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151696#issuecomment-1025196367
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure that's viable. `scudo` (the only hardened malloc that works with dhcpcd) is only supported on x86_64 and aarch64, so we'd have to fall back to libc. the hardened system malloc is specified in `/etc/ld-nix.so.preload` though, for all we know we'd have to preload *libc* via LD_PRELOAD to override that, and that's even more of a hack than disabling privsep :(
