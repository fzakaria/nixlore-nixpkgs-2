From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cffi: patch closures to work on M1 machines
Date: Wed, 05 Oct 2022 01:07:20 +0000
Message-ID: <187636.c1267787010@nixpkgs.nixlore.dev>
In-Reply-To: <187636@nixpkgs.nixlore.dev>
References: <187636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187636#issuecomment-1267787010
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In practice, if this can be made to work with Apple's fork of `libffi`, I don't mind that solution either. It would best mimic the status quo for most users of `libffi`/`cffi` on Mac who don't use nixpkgs, and it includes the code in https://github.com/libffi/libffi/pull/621.

I'm currently under the impression that https://github.com/libffi/libffi/pull/621 is the only gap remaining for closures to work on signed apps with hardened runtime enabled, so I treated that gap as the only one that would make using Apple's preferred to using the open source version, but I haven't done a thorough analysis of the differences.

With respect to security, I don't yet fully understand how the implementation in `libffi` works around the write+executable memory requirement for closures using MAP_SHARED -- so I haven't been able to progress with a solution upstream. But I'm pretty confident that `libffi` built on aarch64-darwin uses [static trampolines](https://sourceware.org/pipermail/libffi-discuss/2020/002559.html), which sidesteps this issue entirely.

If the decision is made to continue using `libffi` on darwin, to address the security concerns, ~perhaps it would be better to scope the patch only to aarch64-darwin or just darwin (for which I am less confident that the MAP_SHARED attack surface isn't present, but in which case stock `cffi` trusts right now anyway)~ (`cffi` already does this using the `__APPLE__` symbol).
