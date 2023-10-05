From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 08:05:46 +0000
Message-ID: <259039.c1748331551@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1748331551
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't be so hasty to come to broad conclusions like this. musl's "simplicity" also means it's missing security features such as an implementation of `fortify` hardening (and the external `fortify-headers` project that we use to provide basic support in musl/nixpkgs only has `_FORTIFY_SOURCE=1` support).

> Also Intel CET: [gitlab.archlinux.org/archlinux/packaging/packages/glibc/-/blob/main/PKGBUILD?ref_type=heads#L54](https://gitlab.archlinux.org/archlinux/packaging/packages/glibc/-/blob/main/PKGBUILD?ref_type=heads#L54) which protects from a whole class of Control-flow security bugs.

I think these are valid concerns, but aren't as big a deal as they appear. We don't have very much code in the wrapper, and it's a fairly closely watched piece of code. The runtime (including the dynamic linker) ends up being the bulk of the code actually run, and thus the bulk of the attack surface. Switching to a minimal, statically linked libc improves that markedly.

> My impression when digging into musl has also been that it has had far fewer eyes on it. My stance would be neutral.

The amount of eyeballs on glibc doesn't trade off particularly well against its complexity and codebase quality. It's genuinely an incredibly messy codebase with a lot of spooky action at a distance. In my personal experience, it's really not fun to read or work on, and I doubt that any one person can actually hold the whole thing in their head. I think that musl probably gets a better bang for its buck per eyeball; there just really isn't much code, and it's written in a much cleaner style.
