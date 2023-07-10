From: "nickdesaulniers" <nickdesaulniers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel cannot be linked with the wrapped lld
Date: Mon, 10 Jul 2023 16:18:14 +0000
Message-ID: <242244.c1629278652@nixpkgs.nixlore.dev>
In-Reply-To: <242244@nixpkgs.nixlore.dev>
References: <242244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242244#issuecomment-1629278652
X-GitHub-Login: nickdesaulniers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Background perspective from upstream kernel maintainer for LLVM support:

Once in a while we get issues reported that aren't reproducible for us on our machines; some Linux distros make changes to the implicit default values of their toolchains when configuring the builds of their toolchains. Unless the kernel's build system is explicit in setting these flags, we can get build failures (such as what's reported above) that appear to be specific to one distro's toolchain distribution.

Personally, I'm curious if NixOS makes changes to ld.lld or wraps it in a script that implicitly sets other flags?
