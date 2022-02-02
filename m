From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd confinement for services using systemd.packages (e.g. mpd)
Date: Wed, 02 Feb 2022 10:14:55 +0000
Message-ID: <157787.c1027780836@nixpkgs.nixlore.dev>
In-Reply-To: <157787@nixpkgs.nixlore.dev>
References: <157787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157787#issuecomment-1027780836
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, why not just put the confinement stuff in foo.service.d/confinement.conf in the first place? It wouldn't work if there is no foo.service file but OTOH, confinement without any other unit options set wouldn't make sense anyway, right?

If we can do that it'd work, yes. I don't think we should worry about the "no foo.service" case, it doesn't make sense without Start/Stop/whatever directives anyway.
Looking at `generateUnits` in `nixos/lib/systemd-lib.nix` I don't see how we could control the name to be confinement.conf directly as is, but perhaps you had an idea?
