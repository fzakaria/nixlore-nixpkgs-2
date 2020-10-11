From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmonad: put the correct xmonad binary in PATH
Date: Sun, 11 Oct 2020 23:36:16 +0000
Message-ID: <100141.c706786095@nixpkgs.nixlore.dev>
In-Reply-To: <100141@nixpkgs.nixlore.dev>
References: <100141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100141#issuecomment-706786095
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I now understand why people might want the vanilla `xmonad` in their `PATH`:

The standard keybinding for restarting `xmonad` actually goes through a somewhat convoluted process (detailed in [this discussion](https://github.com/xmonad/xmonad/pull/240)), which involves executing the xmonad from `PATH` and makes assumptions about it, namely that it uses the `xmonad` entry point.

But if people use `launch` as entry point (the example actually advertises this), putting the configured binary in path will break that key binding.
I think its still more consistent to have the configured `xmonad` in `PATH`, as this
* avoids accidentally dropping you into an vanilla `xmonad` (without any config) by not overwriting and pressing the standard `mod+q` key binding
* allows you to `restart` into the new `xmonad` after rebuilding your system by adding a key binding that calls `restart "xmonad" True`

But the module description / docs could be improved somewhat in this regard ;-) will look into that..

The one thing I am still worried about a bit is that some people may rely on the following workflow atm:
configure `xmonad` with `nixos + config` but have a copy of that `xmonad.hs` in `.xmonad`
-> change that local copy, use `mod+q` to recompile and exec into it
-> when you are satisfied with the result, copy+paste that into your `nixos` config
That workflow can be saved by making your own binary do the recompilation / exec on startup, but requires significantly more insight than previously.

Apart from what this pr does there are two other other sensible approaches I can think of in the case of xmonad configured through the `config` module option:
* put nothing into `PATH`, but put both `xmonad` versions in a read only variable of the module: This will avoid accidentally dropping ppl into unconfigured `xmonad`, if they want either the old behavior or the one from this pr, they can explicitly put either one or the other in `PATH`
* put both in `PATH` but under different names (say `xmonad` and `xmonad-configured`). Can still accidentally dropping ppl into unconfigured `xmonad`, but also allows users to restart into `xmonad-configured` if they want.
