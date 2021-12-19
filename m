From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Sun, 19 Dec 2021 18:45:52 +0000
Message-ID: <146795.c997441439@nixpkgs.nixlore.dev>
In-Reply-To: <146795@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#issuecomment-997441439
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can get this to run, but still get permission denied for route and ifconfig if it's on the nixos service.
```
sudo systemd-run -P -pRuntimeDirectory=tetrd -pRootDirectory=/run/tetrd -pBindReadOnlyPaths="/nix/store /nix/store/8hrr221p6qd1zdnnx311bjdfdsbkbmin-net-tools-2.10/bin/route:/usr/bin/route /nix/store/8hrr221p6qd1zdnnx311bjdfdsbkbmin-net-tools-2.10/bin/ifconfig:/usr/bin/ifconfig" -pBindPaths="/etc /run /var" /nix/store/swwcbwffp2zsnjljb57dhphm1002wvj3-tetrd-1.0.4/opt/Tetrd/bin/tetrd
```
This has to be some sort of hardening on nixos's side.
