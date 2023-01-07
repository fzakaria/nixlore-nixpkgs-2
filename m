From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aarch64: enable rebootstrap, upgrade to gcc11
Date: Sat, 07 Jan 2023 13:36:23 +0000
Message-ID: <209462.c1374484257@nixpkgs.nixlore.dev>
In-Reply-To: <209462@nixpkgs.nixlore.dev>
References: <209462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209462#issuecomment-1374484257
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The extra gcc build is because glibc can't do static linking. So the bootstrap busybox is built with musl, which gets its own build of gcc.
> 
> It's easy to avoid by copying the statically-linked `busybox` from the old bootstrap files to the new one. I am too tired to add this tonight, I will do it in the morning.

Heh, that will make it `notQuiteFreshBootstrapTools`.

Presence of `busybox` means that `busybox` update will trigger world rebuild on `aarch64` while previously it was mostly `nix` and it's reverse dependencies. `maintainers/scripts/rebuild-amount.sh` says it was affecting 134 packages.

It also might actually make pulling in patches as derivations slightly more significant: `curl` gets pulled in for the similar reason. Don't know if it's actually needed to be built if fixed output derivation is already present in local store. And it's not very important as `curl` update triggers large rebuilds anyway. But will make `curl` update tests more annoying on `aarch64-linux`.
