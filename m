From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-derivation.nix: allow equality-test of meta-check-failing derivations
Date: Sat, 28 Jan 2023 13:07:14 +0000
Message-ID: <213096.c1407395294@nixpkgs.nixlore.dev>
In-Reply-To: <213096@nixpkgs.nixlore.dev>
References: <213096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213096#issuecomment-1407395294
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some investigation of how many packages would have their evaluation fixed when cross-compiling:

This fixes evaluation of 3066 packages when cross-compiling from `{ system = "x86_64-linux"; }` to `{ system = "x86_64-freebsd"; useLLVM = true; }`.  Mine only fixes eval of 254.

For a cross case that's more typical of most Nixpkgs users, `{ system = "x86_64-linux"; }` to `{ system = "aarch64-linux"; }`, there are still 941 packages that can now be evaluated as a result of this change.
