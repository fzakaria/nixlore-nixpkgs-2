From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: fix running wayland firefox built with LTO and some miscellaneous improvements
Date: Fri, 15 Jan 2021 03:26:40 +0000
Message-ID: <106617.c760621019@nixpkgs.nixlore.dev>
In-Reply-To: <106617@nixpkgs.nixlore.dev>
References: <106617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106617#issuecomment-760621019
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault I do not mind applying that patch but from what I can tell (using `nix repl`) both `overrideCC clangStdenv llvmPackages.lldClang` and `overrideCC stdenv llvmPackages.lldClang` end up pointing to the same `/nix/store/<hash>-stdenv-linux`. The only difference is that non-LTO will be built with clangStdenv (I have not confirmed if it builds). If that is the intended goal I will go ahead apply and test the patch with ltoSupport set to false.
