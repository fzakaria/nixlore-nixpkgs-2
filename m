From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] firefox: take LLVM tools from buildStdenv
Date: Fri, 21 May 2021 11:19:28 +0000
Message-ID: <123886.c845880002@nixpkgs.nixlore.dev>
In-Reply-To: <123886@nixpkgs.nixlore.dev>
References: <123886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123886#issuecomment-845880002
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this is how the `bintools` used for `clangUseLLVM` is chosen: If `null` is passed as `bootBintools`, then we use the LLVM bintools including `lld` as linker, otherwise whatever is passed in from the outside.

<https://github.com/NixOS/nixpkgs/blob/acb7a605e21db44bc6e2fa7b11e1cdfbe082f4c0/pkgs/development/compilers/llvm/11/default.nix#L52-L59>

The default is `pkgs.bintools{,NoLibc}` which I don't think will differ from `stdenv.cc.bintools` usually.

https://github.com/NixOS/nixpkgs/blob/acb7a605e21db44bc6e2fa7b11e1cdfbe082f4c0/pkgs/top-level/all-packages.nix#L12738-L12767

The intention behind these changes is to make `useLLVM` more flexible: You can now either have `useLLVM` with `lld` like it used to be or use other linkers (cctools, bfd, …).
