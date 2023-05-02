From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim-nightly (darwin)
Date: Tue, 02 May 2023 22:21:25 +0000
Message-ID: <229275.c1532230756@nixpkgs.nixlore.dev>
In-Reply-To: <229275@nixpkgs.nixlore.dev>
References: <229275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229275#issuecomment-1532230756
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would say let the darwin build of neovim-nightly rot if nobody complains about it.

I will complain about it 🙃

I will also give this a go tomorrow, but `buildLuarocksPackage` ignoring the Makefile already rules out most the obvious things to try ...

---

Just documenting some ideas: The `lpeg` rockspec currently defines `build.type` as `builtin`. Looks like `make` is also an option:

> build.type (string) - The LuaRocks build back-end to use. Example: "make"

[Source](https://github.com/luarocks/luarocks/wiki/Rockspec-format)

Maybe patching the rockspec is the way to go?
