From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cant mount a ntfs drive in thunar with boot.supportedFileSystems = ["nfts"]; enabled
Date: Wed, 19 Jul 2023 13:12:39 +0000
Message-ID: <243234.c1642059086@nixpkgs.nixlore.dev>
In-Reply-To: <243234@nixpkgs.nixlore.dev>
References: <243234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243234#issuecomment-1642059086
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do i check?

Simply with `mount`.

> Without it the mount command doesnt mount too

I checked the Arch wiki.
Without `-t`, it tries `ntfs-3g`, then `ntfs`. If you want `ntfs3` it must be used explicitly with `mount -t ntfs3`.

> Yeah it doesnt work

I just tried myself, two ntfs drives mounted no problem with Thunar. (With `ntfs3`)
Used latest `nixpkgs-unstable`, with:

```nix
programs.thunar.enable = true;
programs.thunar.plugins = with pkgs.xfce; [
  thunar-volman
];
services.gvfs.enable = true;
```

So... I don't know, maybe try `sudo ntfsfix -bd /dev/sda1`? (Replace `/dev/sda1` with appropriate path)
