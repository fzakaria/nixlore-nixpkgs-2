From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add dunst service
Date: Sat, 06 Feb 2021 20:10:42 +0000
Message-ID: <112100.c774536289@nixpkgs.nixlore.dev>
In-Reply-To: <112100@nixpkgs.nixlore.dev>
References: <112100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112100#issuecomment-774536289
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume this is because NixOS is doing a daemon-reload on
> the user units, and the command changed because the config file
> changed.

Correct, nixos-rebuild switch will do a daemon-reload but won't
restart user servics. I'm not sure why, but it has been documented
in the manual[1].

> However, testing this using `notify-send` (or any notification that
> I'm testing) seems to always start a new dunst process that does not
> use the right config.

That's most likely due to dbus autostarting dunst, skipping the unit
file. I'm not familiar with dbus so I don't know how any of this work,
but you could workaround it buy placing the configuration file in
/etc/dunst/dunstrc, instead of overriding the `ExecStart`.

[1]: https://nixos.org/manual/nixos/unstable/index.html#sect-nixos-systemd-nixos
