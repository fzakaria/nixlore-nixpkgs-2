From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Tue, 14 Dec 2021 23:08:49 +0000
Message-ID: <141398.c994124893@nixpkgs.nixlore.dev>
In-Reply-To: <141398@nixpkgs.nixlore.dev>
References: <141398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398#issuecomment-994124893
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this fix actually addresses #65415 as not all distros use `/etc/zoneinfo`.

Could we consider the following instead:

1. for #65415, patch [`tzfile.h`](https://github.com/bminor/glibc/blob/595c22ecd8e87a27fd19270ed30fdbae9ad25426/timezone/tzfile.h#L25) to replace `/usr/share` with `${pkgs.tzdata}/share` in the default `TZDIR` value (this makes glibc depend on tzdata, I don't know if this is a problem)
2. for #105049, set `TZDIR` to `/etc/zoneinfo` in the environment before [calling systemd](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-2-init.sh#L174) in NixOS' init script. This is probably redundant with 1.
