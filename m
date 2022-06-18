From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: startx display manager does not support autoLogin.
Date: Sat, 18 Jun 2022 06:58:04 +0000
Message-ID: <177924.c1159378614@nixpkgs.nixlore.dev>
In-Reply-To: <177924@nixpkgs.nixlore.dev>
References: <177924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177924#issuecomment-1159378614
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so it should not be classified as such, if i just want the startx command i would just install the package... right?...

No, it's not just that: out-of-the-box startx/xinit will not work (properly) because the X.org configuration is not linked to /etc/X11, also `xorgserver` won't be called with the arguments specified in `services.xserver`.

> if startx.enable is being classified as desktopManager, then should also support autologin and autorun. 

Why? Not even all the "proper" display managers support autologin.

> So, how can i autologin at tty1 only?...

I think you're all overthinking it. It's pretty simple to setup:
```
  services.getty.autologinUser = "alpha-bit";
  environment.loginShellInit = ''
    if test "$(tty)" = "/dev/tty1" && ! pgrep -f xserver; then
      startx &
    fi
  '';
```
