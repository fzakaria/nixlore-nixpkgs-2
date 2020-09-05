From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-color-emoji: init at unstable-2020-04-13
Date: Sat, 05 Sep 2020 06:37:48 +0000
Message-ID: <94125.rc483918574@nixpkgs.nixlore.dev>
In-Reply-To: <94125.rc475267326@nixpkgs.nixlore.dev>
References: <94125@nixpkgs.nixlore.dev> <94125.rc475267326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94125#discussion_r483918574
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/apple-color-emoji/default.nix b/pkgs/data/fonts/apple-color-emoji/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dontConfigure = true;
> +
> +  nativeBuildInputs = [ python zopfli pngquant imagemagick which ];
> +
> +  enableParallelBuilding = true;
> +
> +  patchPhase = ''
> +    substituteInPlace Makefile --replace 'HOME/.local/' 'out/'

Thanks for reminding me! bad news, I changed to latest rev, tried to build. still it failes to build with this error.
Same error as [GitHub CI](https://github.com/samuelngs/apple-emoji-linux/runs/1036473672?check_suite_focus=true)
```
Dropped outline ('glyf', 'CFF ') and related tables.
Output font 'AppleColorEmoji.ttf' generated.
Traceback (most recent call last):
  File "map_pua_emoji.py", line 73, in <module>
    main(sys.argv)
  File "map_pua_emoji.py", line 69, in main
    add_pua_cmap(argv[1], argv[2])
  File "map_pua_emoji.py", line 61, in add_pua_cmap
    glyph_name = get_glyph_name_from_gsub([ch1, ch2], font)
  File "map_pua_emoji.py", line 43, in get_glyph_name_from_gsub
    ligatures = lookup.SubTable[0].ligatures
  File "/nix/store/pf57mqvrygkxl8r4s75f2fd7qff394ji-python3-3.8.5-env/lib/python3.8/site-packages/fontTools/ttLib/tables/otBase.py", line 548, in __getattr__
    raise AttributeError(attr)
AttributeError: ligatures
make: *** [Makefile:145: AppleColorEmoji.ttf] Error 1
rm AppleColorEmoji.tmpl.ttx build/emoji/emoji_ufe82b.png
builder for '/nix/store/n7mhpi8v4lvpizca88iksi02144ixc8l-apple-color-emoji-unstable-2020-08-27.drv' failed with exit code 2
error: build of '/nix/store/n7mhpi8v4lvpizca88iksi02144ixc8l-apple-color-emoji-unstable-2020-08-27.drv' failed
```
I would like to make a PR to fix if I could, but I'm new to programming in general. I don't know where to start investigating the reason.
Seems like build error starts after [updating emoji icons](https://github.com/samuelngs/apple-emoji-linux/commit/35656af89ce7e1e4b2afc9360eaa32bac2a0d705)
