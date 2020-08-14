From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix build on Darwin
Date: Fri, 14 Aug 2020 20:45:37 +0000
Message-ID: <95364.c674265393@nixpkgs.nixlore.dev>
In-Reply-To: <95364@nixpkgs.nixlore.dev>
References: <95364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95364#issuecomment-674265393
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > which one should we be using for neovim?
> 
> luajit.
> 
> > but I'm also seeing the upstream issue [luarocks/luarocks#1160](https://github.com/luarocks/luarocks/issues/1160) is still open 😮
> 
> Yea, this was sort of already requested at [luarocks/luarocks#339](https://github.com/luarocks/luarocks/issues/339) which is even more ancient.
> 
> > From my understanding, we can avoid immediate breakage with this PR by referencing libluv.1.30.0.dylib directly, instead of libluv.dylib which has this flaky symlink issue ... while upstream Lua gets their house in order.
> 
> Sounds good to me. Please use `${libluv.version}` in place of `1.30.0`.

Thank you, appreciated. A couple notes:

Standardized on `lua.pkgs.luv.libluv` (some stanzas referenced `lua.pkgs.luv` instead).

Both `luajit.pkgs.luv.version` and `luajit.pkgs.luv.libluv.version` give `"1.30.0-0"`, in order to derive `1.30.0` the trailing `-0` must be stripped, which I'm currently doing with `with builtins; head (match "([0-9.]+).*" luv.version)` (suggestions for improvement welcome).
