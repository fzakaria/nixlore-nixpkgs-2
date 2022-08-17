From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Wed, 17 Aug 2022 05:49:46 +0000
Message-ID: <185297.c1217490775@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1217490775
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hrm, `pkgs/top-level/linux-kernels.nix` still has `linux_default = packages.linux_5_15;`, so packages like `cargo-flamegraph` which depend on `perf` don't build after this.
> 
> I don't know what the right solution is. It's unfortunate that `libopcode` changed the API when they added pretty-printing instead of exposing a new function and having the old one invoke it with a sensible default.
> 
> In the meantime maybe we should `throw`, since if the patch is neither applied nor included (kernel>=5.20) there is no hope of compilation succeeding? i.e.:
> 
> https://github.com/NixOS/nixpkgs/pull/186318/files#r947293455

Note that this PR is a draft. It will require a bit of porting for older kernels (or pulling in older `libbfd` version for older kernels).

PR you linked is already merged into `master`, does it cause build failures for you on `master` as well? Can you specify which attributes?
