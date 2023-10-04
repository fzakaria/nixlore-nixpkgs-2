From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 20:01:21 +0000
Message-ID: <259039.c1747553829@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1747553829
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not disputing the fix being applied here, but
> 
> > musl is specifically focused on security and simplicity, and the code is written accordingly. I'm pretty confident it's a better bet than glibc.
> 
> I wouldn't be so hasty to come to broad conclusions like this. musl's "simplicity" also means it's missing security features such as an implementation of `fortify` hardening (and the external `fortify-headers` project that we use to provide basic support in musl/nixpkgs only has `_FORTIFY_SOURCE=1` support). My impression when digging into musl has also been that it has had far fewer eyes on it. My stance would be neutral.

Also Intel CET: https://gitlab.archlinux.org/archlinux/packaging/packages/glibc/-/blob/main/PKGBUILD?ref_type=heads#L54 which protects from a whole class of Control-flow security bugs.
