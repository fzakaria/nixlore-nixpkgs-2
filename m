From: "cschramm" <cschramm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-config-5.15.12 does not build
Date: Wed, 05 Jan 2022 20:06:10 +0000
Message-ID: <153493.c1006039578@nixpkgs.nixlore.dev>
In-Reply-To: <153493@nixpkgs.nixlore.dev>
References: <153493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153493#issuecomment-1006039578
X-GitHub-Login: cschramm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging from other options like `NUMA` and `KEXEC_FILE` in the output it seems like it's not a 64 bit build of the kernel, although `system: "x86_64-linux"` hints at it. Those options do require a 64 bit build, though, so that they do not get read in that case. The condition for the SGX options is fixed in #153525, maybe that helps ... whatever the reason for the 32 bit build might be.
