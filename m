From: "leiflm" <leiflm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] md4c: fix generated pkg-config .pc files
Date: Sat, 18 Sep 2021 17:40:05 +0000
Message-ID: <138286.c922345125@nixpkgs.nixlore.dev>
In-Reply-To: <138286@nixpkgs.nixlore.dev>
References: <138286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138286#issuecomment-922345125
X-GitHub-Login: leiflm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this patch be upstreamed?

I guess not. Here is why:

Looking pkg-config's `--define-variable=prefix=/foo ` option, I'd assume that upstream is right and Nix' CMake handling is actually wrong. There are many patches out there that actually introduce the usage of the `prefix` variable and expect `CMAKE_INSTALL_x` to be relative to that. The intend seems to be facilitating relocations.
