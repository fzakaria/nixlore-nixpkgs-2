From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Thu, 27 Oct 2022 07:10:03 +0000
Message-ID: <191724.c1293089455@nixpkgs.nixlore.dev>
In-Reply-To: <191724@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#issuecomment-1293089455
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `eduke32` breaks because `NIX_CFLAGS_COMPILE` already contains manually added `-I/...-SDL2-2.24.0-dev/include/SDL2` and `grep` only searches for `-I/...-SDL2-2.24.0-dev/include` substring. I think it's a major bug that happens to filter out any attempts of adding `-I` paths into `/include`.
