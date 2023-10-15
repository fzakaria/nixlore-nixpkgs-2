From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sun, 15 Oct 2023 10:09:54 +0000
Message-ID: <247766.c1763342880@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1763342880
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this PR has a [-1](https://matrix.to/#/!XQQVyIbcAcHFvzmcTl:nixos.org/$KPhByVS-ZKpsu_8nPnORomSDS7vIPR26HaGAzqg0IYg?via=nixos.org&via=matrix.org&via=envs.net) currently

I was trying to reproduce it this recently and login worked fine in all 12 login attempts. So I gave up and thought it must have been a dud.

And now I switched to the latest branch and it happened again. I think it might be because of:
```
Oct 15 10:26:51 theo .gnome-shell-wr[2778]: JS ERROR: TypeError: this._prepareStartupAnimation() is undefined
                                            _loadBackground/signalId</id<@resource:///org/gnome/shell/ui/layout.js:688:26
                                            @resource:///org/gnome/shell/ui/init.js:21:20
```
Maybe it has something to do with extensions, I have GPaste, dash-to-dock and Pomodoro. Will continue to try to reproduce.

[Full log](https://github.com/NixOS/nixpkgs/files/12909209/2023-10-15-gnome-45-login-freeze.log)

**Edit:** looks like it might be dash-to-dock https://github.com/micheleg/dash-to-dock/issues/2110

> I noticed, however, that the new Gnome 45 New Image Viewer and Camera apps--Loupe and GNOME Camera--seem to be missing at the moment

I do have them installed – they are part of the core-utillities set out of the box:

https://github.com/NixOS/nixpkgs/blob/b871990d7b1b291cfda7cdfe7998b8621e38be00/nixos/modules/services/x11/desktop-managers/gnome.nix#L488-L492
