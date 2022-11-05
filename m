From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Sat, 05 Nov 2022 19:24:11 +0000
Message-ID: <122547.c1304616684@nixpkgs.nixlore.dev>
In-Reply-To: <122547@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#issuecomment-1304616684
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, so the way `X-Restart-Triggers` works ([b606165](https://github.com/NixOS/nixpkgs/commit/b606165bd9d4c8a1f82160f67bd541f064ed1ddc)) and from what I see in the `switch-to-configuration.pl` script, it looks like aliases are not looked at in any way

This commit is 10 years old, but it's indeed still handled this way today: https://github.com/NixOS/nixpkgs/blob/c4b49b957bfd008a77be9188be0b43a34d5fd01e/nixos/lib/systemd-lib.nix#L292

As for aliases, they are handled by manually creating desired symlinks, just like wantedBy and requiredBy: https://github.com/NixOS/nixpkgs/blob/c4b49b957bfd008a77be9188be0b43a34d5fd01e/nixos/lib/systemd-lib.nix#L226-L244

This is exactly what `systemctl enable` would otherwise do, so it seems to me there isn't anything NixOS-specific going on here, systemd should be applying `dbus.service`'s config to `dbus-broker.service` when aliased… 😕
