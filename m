From: "vkleen" <vkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Mon, 24 Apr 2023 22:21:51 +0000
Message-ID: <228018.c1520902958@nixpkgs.nixlore.dev>
In-Reply-To: <228018@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#issuecomment-1520902958
X-GitHub-Login: vkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that I can't actually get the PowerPC zImage to boot with kexec. Sorry for the half-baked suggestion... Unfortunately, for reasons that I don't understand, doing the same stripping on `vmlinux` as you're doing for MIPS doesn't seem to be enough to get rid of cyclic references.

Stupid workaround: the linux kernel build produces a `vmlinux.strip.gz`; if we set the platform kernel target to that instead of `vmlinux`, this might sidestep the issue.
