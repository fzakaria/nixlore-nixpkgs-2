From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unzip fails unreprroducibily in build sandbox while it succeds outside
Date: Thu, 11 Mar 2021 18:32:00 +0000
Message-ID: <115943.c796951353@nixpkgs.nixlore.dev>
In-Reply-To: <115943@nixpkgs.nixlore.dev>
References: <115943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115943#issuecomment-796951353
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce
```nix
with import (builtins.fetchTarball
  "https://github.com/NixOS/nixpkgs/archive/ee9b92ddf8734c48d554a920c038c1b569a72b74.tar.gz")
  { };
stdenvNoCC.mkDerivation {
  name = "phpMyAdmin";
  src = builtins.fetchurl {
    url =
      "https://files.phpmyadmin.net/phpMyAdmin/5.1.0/phpMyAdmin-5.1.0-all-languages.zip";
  };
  postInstall = ''
    cp config{.sample,}.inc.php
  '';

  buildInputs = [ unzip ];
  installPhase = "mkdir -p $out; cp -R * $out/";
}
```
```
unpacking 'https://github.com/NixOS/nixpkgs/archive/ee9b92ddf8734c48d554a920c038c1b569a72b74.tar.gz'...
these derivations will be built:
  /nix/store/y46ya88pw0lp22dw8wya5ra8fd3z9kk1-phpMyAdmin.drv
building '/nix/store/y46ya88pw0lp22dw8wya5ra8fd3z9kk1-phpMyAdmin.drv'...
unpacking sources
unpacking source archive /nix/store/2q7nxzb60mwiwv4gx4kd20qkjjwz2myc-phpMyAdmin-5.1.0-all-languages.zip
source root is phpMyAdmin-5.1.0-all-languages
setting SOURCE_DATE_EPOCH to timestamp 1614128750 of file phpMyAdmin-5.1.0-all-languages/yarn.lock
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
moving /nix/store/pmpjgj57m1jhs1nw9mpwsyhckb1xbij1-phpMyAdmin/doc to /nix/store/pmpjgj57m1jhs1nw9mpwsyhckb1xbij1-phpMyAdmin/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/pmpjgj57m1jhs1nw9mpwsyhckb1xbij1-phpMyAdmin
patching script interpreter paths in /nix/store/pmpjgj57m1jhs1nw9mpwsyhckb1xbij1-phpMyAdmin
checking for references to /data/veprbl/tmp/nix-build-phpMyAdmin.drv-0/ in /nix/store/pmpjgj57m1jhs1nw9mpwsyhckb1xbij1-phpMyAdmin...
/nix/store/pmpjgj57m1jhs1nw9mpwsyhckb1xbij1-phpMyAdmin
```
```
# sha256sum /nix/store/2q7nxzb60mwiwv4gx4kd20qkjjwz2myc-phpMyAdmin-5.1.0-all-languages.zip
2f29fbfc8884c42290f950b077e0a8af2766507f959f30caef0edaa5fd3e04b9  /nix/store/2q7nxzb60mwiwv4gx4kd20qkjjwz2myc-phpMyAdmin-5.1.0-all-languages.zip
```
