From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: run through dbus
Date: Thu, 22 Jun 2023 20:44:17 +0000
Message-ID: <222826.c1603291401@nixpkgs.nixlore.dev>
In-Reply-To: <222826@nixpkgs.nixlore.dev>
References: <222826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222826#issuecomment-1603291401
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[dbus-broker](https://github.com/bus1/dbus-broker) is an alternative implementation of the D-Bus specification.

Adding `--dbus-daemon=${pkgs.dbus}/bin/dbus-daemon` as done in nix-community/home-manager@02c0546 works, but then it makes `dbus-run-session` always use the reference dbus implementation (and not dbus-broker, even when we specify `dbus.implementation = "broker"`), so I'm not sure it's the right solution.

(Since I've never experienced the 20s delay this PR aims at resolving on my setup, I just removed the `${pkgs.dbus}/bin/dbus-run-session` part altogether, but I guess it's not a good solution either…)
