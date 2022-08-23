From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg libinput configuration is ignored
Date: Tue, 23 Aug 2022 17:09:18 +0000
Message-ID: <188046.c1224365237@nixpkgs.nixlore.dev>
In-Reply-To: <188046@nixpkgs.nixlore.dev>
References: <188046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188046#issuecomment-1224365237
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, `services.xserver.exportConfiguration = true;` got me an Xorg.conf file.

I made an error earlier: apparently a recent gnome upgrade meant I'm now using wayland. Telling gdm to use xorg I see:
```
Aug 23 17:53:07 egalmoth /nix/store/f1pskczpshwwqx5pj88nq0i6lzcy2w1l-gdm-42.0/libexec/gdm-x-session[6923]: (**) Option "NaturalScrolling" "off"
Aug 23 17:53:07 egalmoth /nix/store/f1pskczpshwwqx5pj88nq0i6lzcy2w1l-gdm-42.0/libexec/gdm-x-session[6923]: (**) Option "NaturalScrolling" "on"
Aug 23 17:53:07 egalmoth /nix/store/f1pskczpshwwqx5pj88nq0i6lzcy2w1l-gdm-42.0/libexec/gdm-x-session[6923]: (**) Option "ClickMethod" "clickfinger"
Aug 23 17:53:07 egalmoth /nix/store/f1pskczpshwwqx5pj88nq0i6lzcy2w1l-gdm-42.0/libexec/gdm-x-session[6923]: (**) Option "NaturalScrolling" "off"
```

So it seems to work once I have the configuration, and once I'm actually using xorg again!

I'm still a little confused, as my touchpad doesn't work properly in gdm, (i.e. before logging into gnome), which I thought meant that xorg wasn't configured properly, (but then gnome's own magic takes over and makes it work). But I'd like to be free from gdm anyway, and everything in the config looks okay now, so I'll just close this.
