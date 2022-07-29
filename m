From: "jbuchermn" <jbuchermn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript marked as unsupported on aarch64-darwin
Date: Fri, 29 Jul 2022 09:58:10 +0000
Message-ID: <183481.c1199092646@nixpkgs.nixlore.dev>
In-Reply-To: <183481@nixpkgs.nixlore.dev>
References: <183481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183481#issuecomment-1199092646
X-GitHub-Login: jbuchermn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Agreed, if someone wants to use nix packages through rosetta they can always explicitly set `system` to `x86_64-darwin`, but if the package set is a mix of `x86_64-darwin` and `aarch64-darwin` someone who wants to avoid rosetta doesn't have a good way of doing so.

Yeah I agree with that. `platforms` should remain as is.

I didn't realize, purescript would use Rosetta as it's built on Haskell and supports arm natively. Unfortunately however, as I realize only now, it is not published prebuilt on aarch64. The obvious solution is to package it from source which I've started doing in a [flake](https://github.com/jbuchermn/purescript-arm/blob/main/flake.nix). That's sufficient for me, I don't need this in nixpkgs. But if you are interested in a PR, I can go ahead and clean it up.
