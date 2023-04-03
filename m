From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't set NIX_LIB*_IN_SELF_RPATH by default
Date: Mon, 03 Apr 2023 16:53:57 +0000
Message-ID: <223861.c1494663740@nixpkgs.nixlore.dev>
In-Reply-To: <223861@nixpkgs.nixlore.dev>
References: <223861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223861#issuecomment-1494663740
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's a bit unfortunate timing before a next major release preparation.

Past history shows that we need to make sure toolchains are not too broken before we pull in major desktop environment updates right before NixOS release (like `gnome`) into `staging` and `staging-next` without the fear that broken toolchains mask issues there.

Note that `staging` does not normally get cached either. Only `staging-next` gets rebuilt continuously. Merges from `staging` to `staging-next` happen once in 1-2 weeks. Thus it should not be much difference as it's not an "interactive" process (not even within a day).

I personally use `config.contentAddressedByDefault = true;` when I'm doing benign changes against `stdenv` and expect no/little binary changes even if derivations change a lot.

Otherwise large-scale changes with many incremental steps might warrant a separate jobset on hydra to allow multiple iterations to get something into shape. This approach is usually used for `glibc`, default `gcc` and similar large-scale updates with a high chance to break large percentage of `nixpkgs`.
