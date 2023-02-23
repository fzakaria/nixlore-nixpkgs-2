From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv/generic/setup.sh: enable parallel installs for parallel builds
Date: Thu, 23 Feb 2023 11:54:25 +0000
Message-ID: <217568.c1441631849@nixpkgs.nixlore.dev>
In-Reply-To: <217568@nixpkgs.nixlore.dev>
References: <217568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217568#issuecomment-1441631849
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another unknown is whether this affects r13y (certain parallel builds have done so in the past) which is also why I'd prefer this being off by default.

Yes, if we don't always parallel-build due to race conditions making output less deterministic than it could be, and the main case where parallel install helps is building during the install phase, same considerations probably apply.

> Therefore, I'd advocate for this feature being handled the same as `enableParallelBuilding`; disabled by default unless `config.enableParallelInstallingByDefault` but enabled by default for select build systems that are known to handle it well and/or benefit from it.

Maybe it should just default to `enableParallelBuilding` then? And override in the very rare case where installation behaves _worse_ than main building.

Notably, `openssl` already has this flag set.
