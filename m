From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: extend buffer overflow check coverage (`-D_FORTIFY_SOURCE=3`)
Date: Sat, 28 Jan 2023 18:23:45 +0000
Message-ID: <211122.c1407457452@nixpkgs.nixlore.dev>
In-Reply-To: <211122@nixpkgs.nixlore.dev>
References: <211122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211122#issuecomment-1407457452
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how feasible it is, but I would suggest tweaking stdenv to add `-D_FORTIFY_SOURCE=2` or `=3` based on toolchain (`gcc`+`glibc`, don't know about `clang` and `musl`) compatibility.

Will also need to target `staging` and possibly require a `hydra` jobset as it has high probability to cause build failures in various corners of `nixpkgs`.
