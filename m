From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.python3Packages.cffi passes -I${buildPackages.python}/include to gcc
Date: Tue, 16 Aug 2022 07:14:14 +0000
Message-ID: <186525.c1216239825@nixpkgs.nixlore.dev>
In-Reply-To: <186525@nixpkgs.nixlore.dev>
References: <186525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186525#issuecomment-1216239825
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not figure out how to do that.

I the undesirable `-I` path is coming from somewhere within the bowels of `setuptools`, which is probably getting it from the `PYTHONPATH` of some derivation (although it is not clear which one -- `cpython`? `setuptools`? `cffi`?).  If that is the case then this is a known not-easily-fixed problem according to this comment by @FRidh:

https://github.com/NixOS/nixpkgs/blob/985524984f344a382519416f42f562eae165ddfb/pkgs/development/interpreters/python/mk-python-derivation.nix#L56

https://github.com/NixOS/nixpkgs/commit/27d3a18ac7d34b66a14b634cb785e8c8caef024b
