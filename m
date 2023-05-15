From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Papirus-icon-theme LibreOffice Calc wrong icon
Date: Mon, 15 May 2023 15:59:22 +0000
Message-ID: <231862.c1548132549@nixpkgs.nixlore.dev>
In-Reply-To: <231862@nixpkgs.nixlore.dev>
References: <231862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231862#issuecomment-1548132549
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's not because of the papirus-icon issue, but because of an error in the libreoffice icon. should have used `libreoffice-calc`, not `calc`.

![Screenshot_20230515_223604](https://github.com/NixOS/nixpkgs/assets/45872139/f56f902a-10fa-45b1-bb8b-823546b5e9cb)

i dual boot with void linux.

void linux `/usr/share/applications/libreoffice-writer.desktop`:
```
[Desktop Entry]
Version=1.0
Terminal=false
Icon=libreoffice-calc
Type=Application
...
```

nixos `/var/run/current-system/sw/share/applications/calc.desktop`:
```
[Desktop Entry]
Version=1.0
Terminal=false
Icon=calc
Type=Application
...
```
i don't know why the `.desktop` file name doesn't start with `libreoffice-`.

cc libreoffice maintainer: @7c6f434c
