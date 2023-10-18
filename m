From: "jicksaw" <jicksaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: Properly wrap clangd to make it usable
Date: Wed, 18 Oct 2023 23:31:10 +0000
Message-ID: <203434.c1769577515@nixpkgs.nixlore.dev>
In-Reply-To: <203434@nixpkgs.nixlore.dev>
References: <203434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203434#issuecomment-1769577515
X-GitHub-Login: jicksaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternative idea: Don't provide `clangd` with `clang`.

The `clangd` in `clang-tools` uses a wrapper for `clang`, which doesn't work if your target doesn't use the wrapped headers (in my case, freestanding embedded). I'd be fine with removing `clangd` from `clang`, but I guess we'd need a `clang-tools-unwrapped`.
