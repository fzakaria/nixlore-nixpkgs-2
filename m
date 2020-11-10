From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.6.0 -> 6.8.0
Date: Tue, 10 Nov 2020 20:50:26 +0000
Message-ID: <103309.c724958608@nixpkgs.nixlore.dev>
In-Reply-To: <103309@nixpkgs.nixlore.dev>
References: <103309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103309#issuecomment-724958608
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meson supports both CMake-style and Autotools style options for GNU directory paths, so either will work.

Unfortunately, you are experiencing the issue that we want software to load sysconfig, localstate, etc. from `/` but install it to `$out`. We achieved that with Make by overriding the relevant variables for installation in `installFlags` but, as I mentioned, this is not possible with Ninja. You will need to replace the `install_dir`s by a patch like we do for [fwupd](https://github.com/NixOS/nixpkgs/blob/fd950b9fc7bc97f38b5583bd08e3840834ea6712/pkgs/os-specific/linux/firmware/fwupd/add-option-for-installation-sysconfdir.patch) or use an extremely ugly `DESTDIR` hack like we do for [GDM](https://github.com/NixOS/nixpkgs/blob/cdbc633771ff46d4d985272aaeb5334342becaf2/pkgs/desktops/gnome-3/core/gdm/default.nix#L140-L162).
