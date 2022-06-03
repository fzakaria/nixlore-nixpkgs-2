From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf 0.7.0 -> 0.8.0, bpftrace: 0.14.1 -> 0.15.0
Date: Fri, 03 Jun 2022 23:13:46 +0000
Message-ID: <175467.c1146443243@nixpkgs.nixlore.dev>
In-Reply-To: <175467@nixpkgs.nixlore.dev>
References: <175467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175467#issuecomment-1146443243
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 ok so I took that kernel and looked a bit more, it looks like it has `CONFIG_DEBUG_INFO_REDUCED` which disables `CONFIG_DEBUG_INFO_BTF`.

Now we're not enabling THAT, but it's been turned on by default in [ed938a4bfc58](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=ed938a4bfc58cd86eddcb4b1c9d582a435ffcf7b) ("arm64: defconfig: Use DEBUG_INFO_REDUCED") in 5.13, so we need to disable it back.

What kernel are you running on?

Either way, I think it's unrelated enough to this update that we can merge the bpftool update: we've both confirmed bpftrace works on aarch64 if kernel config is OK.
And I'll send another PR that disables `DEBUG_INFO_REDUCED` for aarch64...
