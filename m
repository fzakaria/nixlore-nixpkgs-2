From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmonad: put the correct xmonad binary in PATH
Date: Fri, 25 Dec 2020 04:16:15 +0000
Message-ID: <100141.c751165392@nixpkgs.nixlore.dev>
In-Reply-To: <100141@nixpkgs.nixlore.dev>
References: <100141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100141#issuecomment-751165392
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one thing I am still worried about a bit is that some people may rely on the following workflow atm:
> configure `xmonad` with `nixos + config` but have a copy of that `xmonad.hs` in `.xmonad`
> -> change that local copy, use `mod+q` to recompile and exec into it
> -> when you are satisfied with the result, copy+paste that into your `nixos` config

@xaverdh That's precisely the workflow I was using. It's not ideal, but when I'm making frequent changes to my config it's a quick way to try things out.

Thanks for providing the example `compileRestart` function. I found that in order to get it working, I had to add the following to my `environment.systemPackages`:
```nix
(haskellPackages.ghcWithPackages (ps: with ps; [xmonad xmonad-contrib]))
```
Is that expected? I ask because I didn't need to do this previously, and while I don't mind adding it, I'd like to better understand what changed.
