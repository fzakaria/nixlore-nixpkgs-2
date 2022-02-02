From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd confinement for services using systemd.packages (e.g. mpd)
Date: Wed, 02 Feb 2022 09:28:20 +0000
Message-ID: <157787.c1027741430@nixpkgs.nixlore.dev>
In-Reply-To: <157787@nixpkgs.nixlore.dev>
References: <157787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157787#issuecomment-1027741430
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In nixos/lib/systemd-lib.nix for systemd.units units we check if the original unit exists and if so install the unit as foo.d/override.conf, a similar check could be added to install overlapping units from systemd.packages as override as well.
Note care would need to be taken about the override name, because in this case we'd get 2 overrides, so the overrides will also need different names, so this is not trivial.

Hm, why not just put the confinement stuff in `foo.service.d/confinement.conf` in the first place? It wouldn't work if there is no `foo.service` file but OTOH, confinement without any other unit options set wouldn't make sense anyway, right?

> Alternatively, the confinement code could try to generate the list of bind paths not as a separate unit file but as a list to fill in `systemd.services.<servicename>.serviceConfig.Bind(ReadOnly)Paths` directly; that would avoid one level of collision and solve the issue at hand. there's quite a few readink calls involved so I'm not sure if that's possible however...

Unfortunately, this would involve an IFD because we need to already know the runtime closure of the package(s) in hand.
