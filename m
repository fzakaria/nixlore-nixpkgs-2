From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Tue, 01 Jun 2021 21:04:35 +0000
Message-ID: <124308.c852443962@nixpkgs.nixlore.dev>
In-Reply-To: <124308@nixpkgs.nixlore.dev>
References: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308#issuecomment-852443962
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the new `programs.steam` module, packages are automatically picked up from `hardware.opengl.extraPackages{,32}`:
``` nix
{
  hardware.opengl.extraPackages32 = with pkgs.pkgsi686Linux;
    [ libva ]
    ++ lib.optionals config.services.pipewire.enable [ pipewire ];
}
```
