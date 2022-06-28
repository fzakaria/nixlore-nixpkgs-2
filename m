From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipcalc: add geoip support
Date: Tue, 28 Jun 2022 08:19:30 +0000
Message-ID: <179426.c1168393933@nixpkgs.nixlore.dev>
In-Reply-To: <179426@nixpkgs.nixlore.dev>
References: <179426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179426#issuecomment-1168393933
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And this is how you'd enable it on NixOS:
```nix
    systemd.tmpfiles.rules = [
      "L ${pkgs.geoip.dataDir} - - - - ${pkgs.geolite-legacy}/share/GeoIP"
    ];
```
