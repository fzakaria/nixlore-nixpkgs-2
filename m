From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Wed, 28 Apr 2021 10:48:45 +0000
Message-ID: <117081.c828356484@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-828356484
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is quite serious. Could you please try enabling debugging with

```nix
services.xserver.displayManager.gdm.debug = true;
services.xserver.desktopManager.gnome3.debug = true;
systemd.services.fprintd.environment.G_MESSAGES_DEBUG = "all";
```

You will probably need to restart tne computer or at least `systemctl restart display-manager.service fprintd.service`

and check the systemd journal (e.g. in TTY or over SSH)?
