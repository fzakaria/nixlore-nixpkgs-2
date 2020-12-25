From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmonad: put the correct xmonad binary in PATH
Date: Fri, 25 Dec 2020 05:42:10 +0000
Message-ID: <100141.c751177466@nixpkgs.nixlore.dev>
In-Reply-To: <100141@nixpkgs.nixlore.dev>
References: <100141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100141#issuecomment-751177466
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> Thanks for providing the example `compileRestart` function. I found that in order to get it working, I had to add the following to my `environment.systemPackages`:
> 
> ```nix
> (haskellPackages.ghcWithPackages (ps: with ps; [xmonad xmonad-contrib]))
> ```
> 
> Is that expected? I ask because I didn't need to do this previously, and while I don't mind adding it, I'd like to better understand what changed.

Yes that's actually expected (probably should've added that to the docs as well).

The `vanilla xmonad` has a [wrapper](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/window-managers/xmonad/wrapper.nix), that puts `ghc` in place. Now prior to this pr, the running `xmonad with config` used to exec the `xmonad` from `PATH` (i.e. the vanilla one), which then in turn did the recompilation and executed the newly compiled binary. So the compiling was done by the vanilla version, which had knowledge of `ghc` and friends due to the wrapper.

Now in your setup the `xmonad with config` does not do the double exec but rather does the recompilation step directly, so it will not know about `ghc`, unless you put it in `PATH`.
