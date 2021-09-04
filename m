From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-notifyd is not started by dbus
Date: Sat, 04 Sep 2021 12:26:08 +0000
Message-ID: <106494.c912965651@nixpkgs.nixlore.dev>
In-Reply-To: <106494@nixpkgs.nixlore.dev>
References: <106494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106494#issuecomment-912965651
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just looked at it again and think I found the immediate problem.

xfce4-notifyd no longer carries the dbus-1 directories around in the share directory.
```
λ ~/ find /nix/store/vdxhkljhr4fzzcy17y29dm4kpn5zhxgx-xfce4-notifyd-0.2.4/share -name dbus-1                                                                                      ~
/nix/store/vdxhkljhr4fzzcy17y29dm4kpn5zhxgx-xfce4-notifyd-0.2.4/share/dbus-1
λ ~/ find /nix/store/r2k5w1vzmh5g3s6sdapmnffjyq9qki9l-xfce4-notifyd-0.6.2/share -name dbus-1                                                                                      ~
λ ~/   
```

So this appears to be a regression at some point in 2020.

@romildo You seem to have bumped the package and done quite a bit work on xfce. Do you know what could be the cause or a fix here?
