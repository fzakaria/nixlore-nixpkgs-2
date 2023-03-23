From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: Fix launching flatpaks with `DBusActivatable=true`
Date: Thu, 23 Mar 2023 19:40:09 +0000
Message-ID: <222678.c1481789380@nixpkgs.nixlore.dev>
In-Reply-To: <222678@nixpkgs.nixlore.dev>
References: <222678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222678#issuecomment-1481789380
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or do the user services that would be produced by this do not respect `PATH` from the session environment (which would almost certainly contain `flatpak`)?

Correct, when the `DBusActivatable=true` is set, the `PATH` variable does not respect the session environment, rather uses `systemd-path search-binaries-default`.

From https://www.freedesktop.org/software/systemd/man/systemd.service.html#Command%20lines:
> If the command is not a full (absolute) path, it will be resolved to a full path using a fixed search path determined at compilation time. Searched directories include /usr/local/bin/, /usr/bin/, /bin/ on systems using split /usr/bin/ and /bin/ directories, and their sbin/ counterparts on systems using split bin/ and sbin/. It is thus safe to use just the executable name in case of executables located in any of the "standard" directories, and an absolute path must be used in other cases. Using an absolute path is recommended to avoid ambiguity. Hint: this search path may be queried using systemd-path search-binaries-default.

In the case of NixOS, this only includes `${pkgs.systemd}/bin/`, so when launched, these specific flatpaks fail to find the `flatpak` binary.
