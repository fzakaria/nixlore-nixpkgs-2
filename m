From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Games don't work with Steam Linux Runtime
Date: Mon, 15 Nov 2021 07:50:05 +0000
Message-ID: <140543.c968619223@nixpkgs.nixlore.dev>
In-Reply-To: <140543@nixpkgs.nixlore.dev>
References: <140543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140543#issuecomment-968619223
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

are you sure for me something still seems to be broken:
```
pressure-vessel-wrap[5614]: W: Found more than one possible libdrm data directory from provider
pid 5817 != 5812, skipping destruction (fork without exec?)
=== ERROR - You're missing vital libraries to run Rise of the Tomb Raider
=== Either use the steam runtime or install these using your package manager
	libgconf-2.so.4 => not found
	libcups.so.2 => not found
===
pid 5878 != 5812, skipping destruction (fork without exec?)
pid 5884 != 5812, skipping destruction (fork without exec?)
SteamLibrary/steamapps/common/Rise of the Tomb Raider/bin/RiseOfTheTombRaider: error while loading shared libraries: libgconf-2.so.4: cannot open shared object file: No such file or directory
```
while both of the .so.* files should be in the steam-run environment according to nix-locate.
