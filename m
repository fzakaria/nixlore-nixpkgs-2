From: "cscutcher" <cscutcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to start xdg-desktop-portal-gnome after logging on Gnome
Date: Sat, 22 Apr 2023 16:23:05 +0000
Message-ID: <206630.c1518696676@nixpkgs.nixlore.dev>
In-Reply-To: <206630@nixpkgs.nixlore.dev>
References: <206630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206630#issuecomment-1518696676
X-GitHub-Login: cscutcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having a similar issue, but in my case, rather than being a timing issue as has been suggested in the home-manager bug, it was a case of missing variables in the systemd user environment. For me the symptom was;

```
    Apr 22 16:45:29 aeryn xdg-desktop-portal-gnome[695413]: Failed to initialize display server connection: Unsupported or missing session type ''
    Apr 22 16:45:29 aeryn systemd[4399]: xdg-desktop-portal-gnome.service: Main process exited, code=exited, status=1/FAILURE
    Apr 22 16:45:29 aeryn systemd[4399]: xdg-desktop-portal-gnome.service: Failed with result 'exit-code'.
    Apr 22 16:45:29 aeryn systemd[4399]: Failed to start Portal service (GNOME implementation).
```

when starting a number of applications. For me, those applications did eventually start, I assume after some timeout expires, but the delay was considerable.

I seem to have resolved my issue by including extra variables via;

```
services.xserver.displayManager.importedVariables = [
    "XDG_SESSION_TYPE"
    "XDG_CURRENT_DESKTOP"
    "XDG_SESSION_DESKTOP"
];
```

Note, it's possible to confirm the variables able to systemd user units with;

```sh
systemctl --user show-environment
```

This works for me, as of nixpkgs 89d59988a72a14e190280ef7f33c2c749bad37b0 with nixos and home-manager as a nixos module, with `none+i3` as my `defaultSession` on X11.
