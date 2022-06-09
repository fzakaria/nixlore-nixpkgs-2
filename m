From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Thu, 09 Jun 2022 21:24:08 +0000
Message-ID: <175622.c1151640474@nixpkgs.nixlore.dev>
In-Reply-To: <175622@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#issuecomment-1151640474
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have been doing more research and getting more familiar with the bpf landscape, and I am beginning to think it would actually be a huge win if nixpkgs had kernel headers and libbpf for each kernel version. This blog post mentions the problem of portability across kernel versions [nakryiko.com/posts/bpf-portability-and-co-re](https://nakryiko.com/posts/bpf-portability-and-co-re/).

Uh ? bpf co-re is precisely about not recompiling your bpf program for each kernel version, for nixos since you'll depend on libbpf that means using the standalone version as well.

As said previously: if you want for your own applications to use the kernel's version feel free to add a new linuxPackages.libbpf, but please keep the standalone libbpf for bcc/bpftrace. Having these depend on the kernel version is a huge loss for me.
