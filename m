From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collision when creating an env with liblapack and openblas
Date: Fri, 26 Aug 2022 11:31:42 +0000
Message-ID: <187875.c1228381608@nixpkgs.nixlore.dev>
In-Reply-To: <187875@nixpkgs.nixlore.dev>
References: <187875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187875#issuecomment-1228381608
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not surprising to me that there is a collision. `openblas` and `liblapack` both their own implementation of `liblapack.so`. Putting both in an environment directly thus will not work. In principle, you only need one of them.

If you want to build a package against different implementations, I would recommend taking a look at the override mechanism: https://nixos.org/manual/nixpkgs/stable/#sec-overlays-alternatives-blas-lapack.
