From: "madonius" <madonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane does not offer a way to add firmware-files
Date: Mon, 08 Feb 2021 10:26:34 +0000
Message-ID: <112337.c775040683@nixpkgs.nixlore.dev>
In-Reply-To: <112337@nixpkgs.nixlore.dev>
References: <112337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112337#issuecomment-775040683
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stand corrected. There is a way to add custom firmware files but it is anything but obvious.
```nix
nixpkgs.config.sane.extraFirmware = [{
    src = "/etc/nixos/";
    name = "1300_0C26.nal";
    backend = "epjitsu";
  }];
 ```
Further, nix wants to rebuild libreoffice anyway. I do not understand why adding a file yields this result.

```shell
# nixos-rebuild dry-run
building the system configuration...
these derivations will be built:
  /nix/store/273yii8gcqiwihqmsx47spnancg8ybgz-libreoffice-6.3.5.2.drv
  /nix/store/myn2lkm1d6ss850lnqz349spjh5chlsy-libreoffice-6.3.5.2.drv
  /nix/store/z9pgca8c4sm4xfhapq4a5k7bwfz0a531-user-environment.drv
  /nix/store/g7yn82hvshkkm9z03xrpr5415mk7jsv2-etc.drv
  /nix/store/d33acwzhxwjj7mnx5gqwap892hawyz3b-nixos-system-quaoar-20.09.3009.8e78c2cfbae.drv
```

The very least this option needs to be documented.
