From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opengl: use requiredKernelConfig
Date: Sat, 20 Aug 2022 21:12:45 +0000
Message-ID: <187588.c1221409043@nixpkgs.nixlore.dev>
In-Reply-To: <187588@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588#issuecomment-1221409043
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if there is any problem with other platforms than Linux

NixOS only supports the Linux kernel, so no need to check for anything else.
I wonder what it does on other architectures like aarch64, which is supported.
But still, that option probably never intended to support anything other than x86_64.
EDIT: IA32_EMULATION should be strictly an x86_64 thing, so no issue here.

> if this conflicts with some other build process in which the kernel is not built (i.e., is kernelConfig always available)

Good question: I looked at the code and while `requiredKernelConfig` is always defined `lib.kernelConfig` is not available in a container (`config.boot.isContainer`). However, we don't have to worry because about that because the checks are also skipped in that case.
