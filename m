From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk2: not reproducible
Date: Sun, 07 May 2023 12:38:08 +0000
Message-ID: <230277.c1537431651@nixpkgs.nixlore.dev>
In-Reply-To: <230277@nixpkgs.nixlore.dev>
References: <230277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230277#issuecomment-1537431651
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if gtk2 might instead get removed from important closures (e.g. gnome ISO in this case).

That's a great point. It looks like the dependency comes in via gnome-shell, gdm and ibus:

```
/nix/store/rjxg4g44r06c62akmqyg21ssqa7agr2y-gnome-shell-44.1.drv
  /nix/store/dq9iakxlpr5mklqbal418s4r19jdzgsi-gdm-44.0.drv
    /nix/store/kfd8hj3qq0jwgx3vc0751s46k2vagnaf-ibus-1.5.28.drv
      /nix/store/k91mii00hays5hzybdwwmgbcihgdrj15-gtk+-2.24.33.drv
```

and also gnome-themes-extra:

```
/nix/store/ydmj7681xzy79v6a3idjwh4nby1akphv-gnome-themes-extra-3.28.drv
  /nix/store/k91mii00hays5hzybdwwmgbcihgdrj15-gtk+-2.24.33.drv
```
