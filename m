From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Fri, 03 Jul 2020 08:42:11 +0000
Message-ID: <92106.rc449457579@nixpkgs.nixlore.dev>
In-Reply-To: <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449457579
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -104,47 +99,79 @@ in
> [...]
> +
> +      serviceConfig = {
> +        WorkingDirectory = cfg.home;
> +        ExecStart = "${pkgs.transmission}/bin/transmission-daemon -f --config-dir ${settingsDir}";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        UMask = "0002";

I don't know the implications of all the hardening options you add, and the umask as well, but here's how upstream's systemd service looks like:

```
[Unit]
Description=Transmission BitTorrent Daemon
After=network.target

[Service]
User=transmission
Type=notify
ExecStart=/usr/bin/transmission-daemon -f --log-error
ExecReload=/bin/kill -s HUP $MAINPID
NoNewPrivileges=true

[Install]
WantedBy=multi-user.target
```

I think we should stick to what upstream suggests.

P.S, our build of this package doesn't include this file, because we don't [do this](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/transmission#n50).
