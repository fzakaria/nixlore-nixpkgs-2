From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd confinement for services using systemd.packages (e.g. mpd)
Date: Wed, 02 Feb 2022 11:22:00 +0000
Message-ID: <157787.c1027840776@nixpkgs.nixlore.dev>
In-Reply-To: <157787@nixpkgs.nixlore.dev>
References: <157787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157787#issuecomment-1027840776
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, for some reason I was convinced systemd.packages would not preserve subdirectories.

Just checked, it works:
```
nixos# systemctl cat mpd | grep '# /'
# /etc/systemd/system/mpd.service
# /nix/store/9njxrh1gliicaikdhgl4z3lgpn6k0190-system-units/mpd.service.d/confinement.conf
# /nix/store/9njxrh1gliicaikdhgl4z3lgpn6k0190-system-units/mpd.service.d/overrides.conf
```

I'll let you open a PR with that?

thanks!
