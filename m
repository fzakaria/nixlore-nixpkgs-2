From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: devendor libbpf
Date: Sun, 04 Apr 2021 09:10:10 +0000
Message-ID: <118121.c813000286@nixpkgs.nixlore.dev>
In-Reply-To: <118121@nixpkgs.nixlore.dev>
References: <118121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118121#issuecomment-813000286
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We cannot use /run/booted-system/kernel-modules/ however in the current form however since it does not contain kernel headers right now but only kernel modules.

I made the same mistake at the start of this thread, but kernel headers do NOT come from kernelPackages : they are packaged in the glibc package, and all kernel builds regardless of version use whatever is in the current glibc (so right now even 5.4 or 4.14 kernels bcc will build with kernel 5.11 kernel headers thanks to this packaging)

This also solves the problem of run-time bcc usage that also needs kernel headers, they can use whatever is in glibc's
