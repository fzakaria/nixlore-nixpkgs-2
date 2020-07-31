From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MESA-LOADER: failed to open $driver
Date: Fri, 31 Jul 2020 12:14:26 +0000
Message-ID: <94315.c667089900@nixpkgs.nixlore.dev>
In-Reply-To: <94315@nixpkgs.nixlore.dev>
References: <94315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-667089900
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using flakes, so probably not relevant to your config, but: 
1. Add a separate nixpkgs version: https://code.balsoft.ru/balsoft/nixos-config/src/branch/master/flake.nix#L6
2. Override `mesa_drivers` and `sway` so that both packages are taken from that old version: https://code.balsoft.ru/balsoft/nixos-config/src/branch/master/modules/packages.nix#L24
3. Override `hardware.opengl.package` because of a NixOS module system quirk (AFAIU the option evaluation happens before overlay application, which results in default package being different from the one available in `pkgs`): https://code.balsoft.ru/balsoft/nixos-config/src/branch/master/modules/hardware.nix#L15
