From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi Does Not Work
Date: Tue, 15 Feb 2022 22:37:36 +0000
Message-ID: <160145.c1040868171@nixpkgs.nixlore.dev>
In-Reply-To: <160145@nixpkgs.nixlore.dev>
References: <160145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160145#issuecomment-1040868171
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ pgrep -U ${USER} -ai dbus
> 1674 /nix/store/1bjb1viyvci75xbayy1a56nw0s2n7rzc-dbus-1.12.20/bin/dbus-daemon --session --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only
> 1826 /nix/store/47whwsyq8zgfjdfc9w6my5zpy4aijq4w-plasma-workspace-5.23.5/bin/gmenudbusmenuproxy
> 3370 /run/current-system/sw/bin/dbus-daemon --syslog --fork --print-pid 5
> ```

Just as I suspected, there are 2 competing D-Bus instances around. The one with `--address=systemd:`, which is started by and cooperates with systemd - and the one with `--syslog --fork --print-pid 5`.

- How do you start your X session?
- Do you use `services.xserver.desktopManager.plasma5.runUsingSystemd = true;` in your NixOS configuration?
- Do you have any custom application starts in your `~/.{profile,bashrc,zshrc,...}`?
