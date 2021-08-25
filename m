From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.riscv*.buildPackages.clang_10+ will fail to build due to passing a Clang-specific option to gcc
Date: Wed, 25 Aug 2021 21:20:10 +0000
Message-ID: <135628.c905883858@nixpkgs.nixlore.dev>
In-Reply-To: <135628@nixpkgs.nixlore.dev>
References: <135628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135628#issuecomment-905883858
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I know that outside of cross-compilation, `clang_11` or `clang_$VERSION` is an alias for `llvmPackages_$VERSION.clang-wrapped`, but in this case it does not seem to have the variables set from `wrapCCWith` like it should. In fact, the store path doesn't even have a `resource-root` directory like native `clang_11` does.
