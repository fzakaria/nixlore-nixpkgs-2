From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ati_drivers_x11: move to alias set
Date: Thu, 03 Jun 2021 21:16:34 +0000
Message-ID: <125564.c854185491@nixpkgs.nixlore.dev>
In-Reply-To: <125564@nixpkgs.nixlore.dev>
References: <125564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125564#issuecomment-854185491
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works as expected:
```
[13:55:54] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -E 'with import ./. { config.allowAliases = false; }; linuxPackages.ati_drivers_x11'
error: attribute 'ati_drivers_x11' missing

       at «string»:1:51:

            1| with import ./. { config.allowAliases = false; }; linuxPackages.ati_drivers_x11
             |                                                   ^
[13:56:31] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -E 'with import ./. { config.allowAliases = true; }; linuxPackages.ati_drivers_x11'
error: ati drivers are no longer supported by any kernel >=4.1

       … while evaluating the attribute 'ati_drivers_x11'

       at /home/jon/projects/nixpkgs/pkgs/top-level/all-packages.nix:20801:5:

        20800|     # aliases or removed packages
        20801|     ati_drivers_x11 = throw "ati drivers are no longer supported by any kernel >=4.1"; # added 2021-05-18
             |     ^
        20802|   });
$ nix-build -E 'with import ./. { }; linuxPackages.ati_drivers_x11'
error: attribute 'ati_drivers_x11' missing

       at «string»:1:22:

            1| with import ./. { }; linuxPackages.ati_drivers_x11
```

Unless people have `config.allowAliases = true;` and in a scenario where `linuxPackages` gets inspected on its contents, then this should fix their issues.
