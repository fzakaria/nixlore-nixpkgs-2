From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Make drop-ins less strict
Date: Sun, 26 Dec 2021 19:11:43 +0000
Message-ID: <150897.c1001229194@nixpkgs.nixlore.dev>
In-Reply-To: <150897@nixpkgs.nixlore.dev>
References: <150897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150897#issuecomment-1001229194
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great if we could somehow get that information via systemd (commands, libsystemd, D-Bus, etc.). E.g. `systemctl show` should already be suitable for the fingerprinting of the current units (it even contains `DropInPaths` in the output) - we'd just have to figure out a way to also output information based on the new /etc/systemd contents (and maybe be careful with some other paths). If this isn't already possible it might be something that upstream could actually be interested in (I guess this should be helpful for other Linux distributions as well - especially other immutable OSes like Fedora Silverblue, etc.).

Edit: For systemctl there's already an interesting option but it doesn't work with `show` yet (extending that might not be that big of a deal):
> --root=
       When used with enable/disable/is-enabled (and related commands), use the specified root path when looking for unit files. If this option is present, systemctl will operate on the file system
           directly, instead of communicating with the systemd daemon to carry out changes.

There's also `switch-root ROOT [INIT]` but that wouldn't be suitable for dry-activate and seems dangerous in general (plus we'd already have much better / more appropriate options).

It might also be cool if we could spin up an isolated sytemd process in the new environment.

Also potentially interesting:
- systemd-delta
- https://serverfault.com/questions/855042/how-do-i-know-if-systemctl-daemon-reload-needs-to-be-run (unfortunately this would only work after the switch and a temporary daemon-reload to another root would likely be too risky/hacky)
- systemctl link
