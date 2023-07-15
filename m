From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.magick: init at 1.6.0
Date: Sat, 15 Jul 2023 19:00:55 +0000
Message-ID: <243687.c1636858074@nixpkgs.nixlore.dev>
In-Reply-To: <243687@nixpkgs.nixlore.dev>
References: <243687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243687#issuecomment-1636858074
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First time packaging for Lua. I get this error when trying to require magick with `(luajit.withPackages(ps: with ps; [ magick ]))`:

```lua
> require('magick')
Package MagickWand was not found in the pkg-config search path.
Perhaps you should add the directory containing `MagickWand.pc'
to the PKG_CONFIG_PATH environment variable
No package 'MagickWand' found
...t-2.1.0-2022-10-04-env/share/lua/5.1/magick/wand/lib.lua:220: Failed to load ImageMagick (MagickWand)
stack traceback:
	[C]: in function 'try_to_load'
	...t-2.1.0-2022-10-04-env/share/lua/5.1/magick/wand/lib.lua:220: in main chunk
	[C]: in function 'require'
	...uajit-2.1.0-2022-10-04-env/share/lua/5.1/magick/wand.lua:2: in main chunk
	[C]: at 0x0045ebd0
	[C]: in function 'require'
	stdin:1: in main chunk
	[C]: at 0x004062c0
```

Already read the [pkg-config](https://nixos.org/manual/nixpkgs/stable/#sec-pkg-config) and [lua](https://nixos.org/manual/nixpkgs/stable/#users-guide-to-lua-infrastructure) docs. Help would be appreciated.
