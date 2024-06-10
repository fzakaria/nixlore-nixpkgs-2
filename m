From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Mon, 10 Jun 2024 21:32:05 +0000
Message-ID: <148535.c2159319560@nixpkgs.nixlore.dev>
In-Reply-To: <148535@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#issuecomment-2159319560
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I'm not sure programs.bcc.enable change much here?

This should work because bcc is built with modules path of /run/booted-system/kernel-modules/lib/modules, which should contain kheaders.ko (nixos kernel is built with CONFIG_IKHEADES=m), and bpftrace until 0.20.4 (excluded) would extract these when required so it will find net/sock.h there... 
Unfortunately because of security problems of using /tmp unsafely they removed the extraction in the stable branch of 0.20.4 (something else might come back in 0.21), so you'll just get a fat warning explaining how to extract it manually with the latest version, and I don't see how programs.bcc would help.

In this particular case, with BTF (CONFIG_DEBUG_INFO_BTF=y on nixos kernel) you actually don't even need that include, bpftrace can resolve `struct sock` without it, so just removing the include works with the latest version (the warning is however still displayed)

I see https://github.com/bpftrace/bpftrace/pull/3156 says the warning should only be displayed if headers are actually needed but this obviously doesn't seem to work, I'll look a bit more into it later....
