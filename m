From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Wed, 26 Jun 2024 11:36:26 +0000
Message-ID: <220204.c2191474542@nixpkgs.nixlore.dev>
In-Reply-To: <220204@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#issuecomment-2191474542
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Although it might be required in the end considering that node closed the issue about support for cross compilation on different bitness and the need to also build it on not only x86 (amd64) architecture.

The change in this PR kinda overrides localSystem arguments of the Nixpkgs when building Node.js (see pkgsi686Linux definition in pkgs/top-level/stage.nix) and I’m not really comfortable with that, also https://github.com/NixOS/nixpkgs/pull/220204#discussion_r1256713670

>I am not sure how to transfer that directly to the nixpkgs because I would probably need to switch build from cross-compilation, but that would use all tools from the host platform.

Hm, at least getting the QEMU wrapper patch seems doable unless I’m missing something here.

- `v8-qemu-wrapper` translates directly to `stdenv.hostPlatform.emulator buildPackages`,
- `{HOST_,}NODEJS_SRC_WRAPPER_FIXUP` goes to the patchPhase (along with the accompanying `0001-add-qemu-wrapper-support.patch` in that directory).
- I don’t see any other unusual configure flags in buildroot package aside from them always using `--cross-compiling` and related flags (on that note, see also #317109 to avoid unnecessary rebases if someone with commit permissions finally sees it).
