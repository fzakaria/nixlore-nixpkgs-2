From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Docker Desktop
Date: Wed, 02 Aug 2023 19:11:16 +0000
Message-ID: <228972.c1662827609@nixpkgs.nixlore.dev>
In-Reply-To: <228972@nixpkgs.nixlore.dev>
References: <228972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228972#issuecomment-1662827609
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure @scarletquasar

Here's my current progress:
```nix
# default.nix

{pkgs ? import <nixpkgs> {}}:
pkgs.stdenv.mkDerivation {
  name = "docker-desktop";

  src = pkgs.fetchurl {
    url = "https://desktop.docker.com/linux/main/amd64/docker-desktop-4.21.1-amd64.deb?utm_source=nixpkgs";
    sha256 = "sha256-0io7DZYc9WwMLAzE4/qLizuY7J8ccsVIQbxh2QoBR3A=";
  };

  builder = ./builder.sh;

  propagatedBuildInputs = with pkgs; [
    docker # /nix/store/*-docker-desktop/usr/local/bin/docker
    qemu

    # Shadowed CLI plugins: *usr/lib/docker/cli-plugins/
    # docker-buildx
    # docker-compose
    # docker-dev
    # docker-extension
    # docker-init
    # docker-sbom
    # docker-scan
    # docker-scout
  ];

  dpkg = pkgs.dpkg;
}
```
```bash
# builder.sh

#!/bin/sh

source $stdenv/setup
PATH=$dpkg/bin:$PATH

dpkg -x $src unpacked

mkdir -p $out
cp -r unpacked/* $out/

mkdir -p $out/share/applications
mv unpacked/usr/share/applications/*.desktop $out/share/applications

mkdir -p $out/etc/systemd/system
mv unpacked/usr/lib/systemd/user/docker-desktop.service $out/etc/systemd/system

cp -r unpacked/opt/docker-desktop/* $out/
```
I had busy days, that's because there's a few progress but you could link all that remains

Keep in mind:
 - [This manual](https://docs.docker.com/desktop/install/linux-install/)
 - Docker desktop binary requires its own systemd service already initialized
 - I don't know how to manage the `/opt` folder in this case, is being referenced for a lot of files, I was thinking about recreate the `.service` and `.desktop` files in Nix, but for now I have other stuff to do I'll appreciate any help with that

The reason why I'm using a `.deb` file is because there's no official access to the source code because of course this is a Docker product
