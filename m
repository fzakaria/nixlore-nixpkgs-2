From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 10 Aug 2023 10:40:16 +0000
Message-ID: <246577.c1672980907@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1672980907
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsLLVM(15).llvmPackages.compiler-rt-no-libc`'s stdenv doesn't have an $AR (and other variables) set in it. I can't immediately see why. Diffing various derivations doesn't show any significant differences which might explain this (stdenv, stdenv.cc, .cc.bintools, for example). This is the first package in the chain and it doesn't compile because CMAKE_AR is set to an empty string, so the build step to build .a files results in ninja trying to exec an empty string.
