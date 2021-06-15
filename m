From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway doesn't run dbus. Slowdowns and errors.
Date: Tue, 15 Jun 2021 17:17:21 +0000
Message-ID: <126970.c861682560@nixpkgs.nixlore.dev>
In-Reply-To: <126970@nixpkgs.nixlore.dev>
References: <126970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126970#issuecomment-861682560
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/swaywm/sway/wiki#gtk-applications-take-20-seconds-to-start

nixos already does it in /etc/sway/config.d/nixos.config
https://github.com/NixOS/nixpkgs/blob/fa0326ce5233f7d592271df52c9d0812bec47b84/nixos/modules/programs/sway.nix#L129

```
# Import the most important environment variables into the D-Bus and systemd
# user environments (e.g. required for screen sharing and Pinentry prompts):
exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP
```

you have to have `include /etc/sway/config.d/*` in your sway config
its done in the default config so if people copy that to their homes its already there https://github.com/NixOS/nixpkgs/blob/fa0326ce5233f7d592271df52c9d0812bec47b84/pkgs/applications/window-managers/sway/default.nix#L32
