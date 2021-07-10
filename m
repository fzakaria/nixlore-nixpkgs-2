From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: groundwork to enable LLVM/LTO builds
Date: Sat, 10 Jul 2021 09:45:25 +0000
Message-ID: <129806.c877607728@nixpkgs.nixlore.dev>
In-Reply-To: <129806@nixpkgs.nixlore.dev>
References: <129806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129806#issuecomment-877607728
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault This may be somewhat unrelated to the PR, but you mentioned trying to compile the kernel with LLVM, so I wanted to share it.

I also tried to get the kernel to compile with LLVM, because of LTO support.
There's an overlay for this in my nixos-config, if you want to take a look: <https://github.com/samuelgrf/nixos-config/tree/linux-zen-clang-lto>, the related files are inside `overlays/linux_zen` & `overlays/linuxPackages_zen`.

Just be aware that it is unfinished, even though the Zen kernel builds fine with LLVM LTO, it unfortunately doesn't boot.
In the last commit I tried to apply the same overlay to Linux 5.13, but builds fail with linking errors.
Also, some of the options set inside `structuredExtraConfig` are unrelated to building with LLVM, I just like to enable them in my kernel builds for better performance.
