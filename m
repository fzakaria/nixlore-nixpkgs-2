From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/generic/make-derivation.nix: always set NIX_HARDENING_ENABLE
Date: Thu, 19 Oct 2023 00:05:11 +0000
Message-ID: <206490.c1769658449@nixpkgs.nixlore.dev>
In-Reply-To: <206490@nixpkgs.nixlore.dev>
References: <206490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206490#issuecomment-1769658449
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaken, the original problem seems to be described here: https://github.com/NixOS/nixpkgs/issues/27218

Fortran complains if we attempt to use either "format" or "fortify" hardening. However, it seems to be taken care of, at least partially by https://github.com/NixOS/nixpkgs/commit/78028df447940506d1b7b819773795c9a3b92e70

So if the toolchain supports Fortran, add-hardening.sh will drop those flags. Thus, setting NIX_HARDENING_ENABLE shouldn't break anything (?). 
Maybe we should add fortify to Fortran's unsupported flags just to be safe?


EDIT:  Oh, it seems it is already handled  in #259070 :pray: 
https://github.com/NixOS/nixpkgs/blob/76f7703d8a7fac6a4002f8f48c86b60160d7edad/pkgs/development/compilers/gcc/default.nix#L416
