From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Thu, 09 Jun 2022 17:08:04 +0000
Message-ID: <175622.c1151385479@nixpkgs.nixlore.dev>
In-Reply-To: <175622@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#issuecomment-1151385479
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been doing more research and getting more familiar with the bpf landscape, and I am beginning to think it would actually be a _huge_ win if nixpkgs had kernel headers and libbpf for each kernel version. This blog post mentions the problem of portability across kernel versions https://nakryiko.com/posts/bpf-portability-and-co-re/.

Using nix{pkgs} to get exactly the right headers and libbpf for a specific kernel version would still seem to be a big benefit even if:
* libbpf tries to compile for many previous kernel versions
* it is still impossible to know what a running kernel actually supports (due to KConfig, etc)
