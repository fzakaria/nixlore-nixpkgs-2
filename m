From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpftrace: 0.16.0 -> 0.17.0
Date: Sat, 04 Feb 2023 05:02:42 +0000
Message-ID: <214001.c1416662929@nixpkgs.nixlore.dev>
In-Reply-To: <214001@nixpkgs.nixlore.dev>
References: <214001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214001#issuecomment-1416662929
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I can run qemu (without kvm is a disaster of timeouts, but recompiling my kernel with kvm enabled and it's actually useable), struggling to upgrade bpftrace because barely 1GB of ram isn't enough when nix itself takes over 500MB... and could reproduce alright.

It looks like a problem with kfuncs in general ; I've opened https://github.com/iovisor/bpftrace/issues/2496

I've opened https://github.com/NixOS/nixpkgs/pull/214485 to disable the test on aarch64 until that is fixed.
