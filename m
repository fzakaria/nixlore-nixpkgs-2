From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Tue, 31 May 2022 21:07:17 +0000
Message-ID: <175622.c1142640570@nixpkgs.nixlore.dev>
In-Reply-To: <175622@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#issuecomment-1142640570
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I also have misunderstood what you tried to do. It sort of makes sense, I wouldn't be adverse to having a kernel.libbpf *as well* as a regular libbpf.
The main reason for me is just what @vcunat said: this is a huge downgrade, and I'm pretty sure latest bcc won't build with it, so we'll be back to the submodule dance?

There are plenty of packages which have two versions available in nixpkgs so I think it's fine to keep the global libbpf package and add an extra kernel.libbpf package if you really want to.


With that out of the way, rationale to keep using standalone libbpf:

libbpf is a fast moving target and its compatibility with its users is quite unstable (it should get better once they release 1.0, hopefully some time end of the year or next year); until then we can't really afford to use an older libbpf with new tools.

OTOH that's not really a problem: bpftrace for example can just be compiled with all the things, and it'll detect at runtime what features are available in the current kernel.
Kernel headers used in userspace like these are part of the kernel abi and must be backwards compatible, so linux guarantees that if the feature is available you'll have no breakage (and I haven't heard of this rule being broken by libbpf yet)

I understand where you're coming from (if it compiles the feature should be available), but the feature could just be gated by a CONFIG_FOO=n so it's not actually a guarantee and your program _must_ handle it.
There's no static way to check target's kernel configuration at compile time!

Good luck :)
