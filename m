From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reach back to upstream on .pc file breakage from systemd/systemd#17009
Date: Sat, 02 Jan 2021 00:24:05 +0000
Message-ID: <106351.c753408776@nixpkgs.nixlore.dev>
In-Reply-To: <106351@nixpkgs.nixlore.dev>
References: <106351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106351#issuecomment-753408776
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the prevelance of `--with-systemdsystemunitdir` through nixpkgs being manually set all over the place;

https://github.com/NixOS/nixpkgs/search?q=systemdsystemunitdir

and given  https://gitlab.gnome.org/GNOME/tracker/-/commit/ac3eeb8b730eb6959240c4c236385152bb04143c was only introduced very recently;

I wonder If the `systemd.pc` discovery mechanism actually worked before. If it did; why are so many packages manually overriding this option?

Note that the `tracker` library that broke in https://github.com/NixOS/nixpkgs/pull/105850  only started shipping `systemd` unitdir support in `3.0.0` (https://gitlab.gnome.org/GNOME/tracker/-/commit/ac3eeb8b730eb6959240c4c236385152bb04143c) and we only merged that change rather recently (https://github.com/NixOS/nixpkgs/commit/d8d4cdc496777f91263a517fd832abb300e82ce4). So maybe it was more coincidental that things started breaking instead of things actually being broken.

If we  add a `--with-systemdsystemunitdir` call to the `tracker` derivation instead it would build again.

Would there be a good way to find out how many packages in nixpkgs actually depend on `systemd.pc` instead of setting `systemdsystemunitdir` explicitly?
