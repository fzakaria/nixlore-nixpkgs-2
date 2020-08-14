From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix build on Darwin
Date: Fri, 14 Aug 2020 19:38:24 +0000
Message-ID: <95364.c674241275@nixpkgs.nixlore.dev>
In-Reply-To: <95364@nixpkgs.nixlore.dev>
References: <95364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95364#issuecomment-674241275
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which one should we be using for neovim?

luajit.

> but I'm also seeing the upstream issue luarocks/luarocks#1160 is still open :open_mouth:

Yea, this was sort of already requested at https://github.com/luarocks/luarocks/issues/339 which is even more ancient.

> From my understanding, we can avoid immediate breakage with this PR by referencing libluv.1.30.0.dylib directly, instead of libluv.dylib which has this flaky symlink issue ... while upstream Lua gets their house in order.

Sounds good to me. Please use `${libluv.version}` in place of `1.30.0`.
