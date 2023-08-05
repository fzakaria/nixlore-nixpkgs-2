From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Sat, 05 Aug 2023 02:37:59 +0000
Message-ID: <241247.c1666359324@nixpkgs.nixlore.dev>
In-Reply-To: <241247@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#issuecomment-1666359324
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the advantage of `flood-for-transmission` is that it replaces the existing web interface (without requiring another service).

I'm using the hardened profile (`imports = [ (modulesPath + "/profiles/hardened.nix") ];`) which [enables AppArmor by default](https://github.com/NixOS/nixpkgs/blob/420250840fc7a672563c3242b95d30e116d30146/nixos/modules/profiles/hardened.nix#L38). The AppArmor profile for `transmission-daemon` in nixpkgs [uses an allowlist to limit the files it can access](https://github.com/NixOS/nixpkgs/blob/66aedfd010204949cb225cf749be08cb13ce1813/pkgs/applications/networking/p2p/transmission/default.nix#L118), including the default `TRANSMISSION_WEB_HOME`. This breaks if you you override `TRANSMISSION_WEB_HOME`, which is why I'm using an overlay instead of just setting `systemd.services.transmission.environment.TRANSMISSION_WEB_HOME` to `pkgs.flood-for-transmission`. I don't think there's an easy way to override the AppArmor profile (and I think it would require a rebuild anyways).
