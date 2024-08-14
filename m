From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugin specific snippets
Date: Wed, 14 Aug 2024 06:16:49 +0000
Message-ID: <172538.c2287940067@nixpkgs.nixlore.dev>
In-Reply-To: <172538@nixpkgs.nixlore.dev>
References: <172538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172538#issuecomment-2287940067
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see.

Something to watch out for (e.g. with the fzf-hoogle-vim example): That will only work with Nvim, but not Vim. It looks like something that should be fixed upstream.

But I see your point, e.g. for Python dependencies. 
I'd prefer the `passthru.initRc` (for vim compatibility) or `passthru.initLua` (for nvim compatibility) option. 
Perhaps the `config` could even default to using it if it's `null`.

> luarocks doesnt care about pkg-config for finding libraries, which is a pain for nixpkgs.

I don't think a plain Lua wrapper for pkg-config would be very hard to implement. And perhaps something like that could be upstreamed to luarocks.
