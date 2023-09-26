From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-3.10-qtile-0.22.1
Date: Tue, 26 Sep 2023 06:04:52 +0000
Message-ID: <252769.c1734883358@nixpkgs.nixlore.dev>
In-Reply-To: <252769@nixpkgs.nixlore.dev>
References: <252769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1734883358
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @Zemrod which display manager are you using? I tried that with Lightdm, but I get a black screen when I try to login, and then get dropped back to Lightdm after some seconds. I didn't find anything in the qtile logs, or in journalctl. Very strange. I did something similar to what you did, but with flakes
> 
> I had the same problem, fixed it with the following by overriding the xsession package that was called. You would need to add the stable release as an overlay (as described earlier in this thread). I am using qtile-unwrapped, if you use standard qtile, you would probably need to update the package name.
> 
> ```nix
>     windowManager.session = [{
>       name = "qtile";
>       start = ''
>         ${pkgs.stable.qtile-unwrapped}/bin/qtile start -b x11 \
>         --config  /home/fabio/.config/qtile/config.py &
>         waitPID=$!
>       '';
>     }];
> ```
> 
> This is basically just copied from the [nixpkgs module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/window-managers/qtile.nix#L54) and there is probably a better way on how to achive this. (I am just getting started)

i cannot believe i overlooked this for like two straight weeks :man_facepalming:
