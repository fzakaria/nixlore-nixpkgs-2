From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Mon, 01 Feb 2021 06:55:01 +0000
Message-ID: <105026.c770619109@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-770619109
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fixed my issue with python by turning `-macosx_version_min` to `11.0`:
> 
> * [bobrik@d253a0c](https://github.com/bobrik/nixpkgs/commit/d253a0ce7447d82605f2347d1ba82ad921986d2d)
> 
> [thefloweringash@93b8881](https://github.com/thefloweringash/nixpkgs/commit/93b8881ae646956eeb9d06d7123ae69cdc321625) is definitely a better way to address this, except I'm not sure that `10.16` is the right default for `aarch64-darwin`, as opposed to `11.0`.

If I run `clang -v` from Xcode to link something it passes `-platform_version macos 11.0.0 11.1`, so I think you're right here. Though it seems like clang 10 [requires the first number to be exactly `10`](https://github.com/llvm/llvm-project/blob/ef32c611aa214dea855364efd7ba451ec5ec3f74/clang/lib/Driver/ToolChains/Darwin.cpp#L1797). When I started clang 11 wasn't released, it's looking like it's time to update the bootstrap tools to be llvmPackages_11. For now I've left it as the incorrect 10.16 value so some things will continue to build.
