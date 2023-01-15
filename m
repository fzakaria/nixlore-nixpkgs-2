From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libjpeg build fails on mingw due to `__attribute__((weak))` patch
Date: Sun, 15 Jan 2023 05:21:36 +0000
Message-ID: <178863.c1383059831@nixpkgs.nixlore.dev>
In-Reply-To: <178863@nixpkgs.nixlore.dev>
References: <178863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178863#issuecomment-1383059831
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this too. `libjpeg-turbo` is a dependency of `SDL2_image` in my case. I'm not cross-compiling static, but I am cross compiling (`nix-build -A pkgsCross.mingwW64.libjpeg_turbo`)

I tried editing the patch to not include the `__attribute__((weak))` but I still got the same failure.

My overlay & patches can be found in [this MR](https://gitlab.com/macaroni.dev/macaroni.nix/-/merge_requests/22/diffs#155c26ac4a42df35c6719df9c5dc60d85595e2cc) for my project.
