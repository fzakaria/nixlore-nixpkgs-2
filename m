From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Fri, 07 Apr 2023 10:25:21 +0000
Message-ID: <223282.c1500156903@nixpkgs.nixlore.dev>
In-Reply-To: <223282@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1500156903
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to introduce `lld` as default linker for the `llvmPackages_16.stdenv` as part of this?

The current behavior is intentional and it certainly should not be tied to LLVM version. As usual, having a separate attribute (in the spirit of the historical `lldClang`) is very much on the table, but in another place.

Why it isn't done yet is simply because it's a bit of a messy situation and a nightmare to name, since you can additionally offer a choice between using libc++ or libstdc++ and even if you are feeling adventurous libunwind/compiler-rt and libgcc. Consequently you get an explosion of possiblities that needs representing somehow.

Platforms and cross bootstrapping would be the ideal fit to represent such things, but our LLVM support there is not quite as advanced and convenient as it could be.
