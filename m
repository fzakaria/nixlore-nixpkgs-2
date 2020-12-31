From: "domust" <domust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Thu, 31 Dec 2020 18:09:29 +0000
Message-ID: <101864.c753018984@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-753018984
X-GitHub-Login: domust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still new to NixOS, so I don't know how to go about implementing this..
I think I understand what needs to be done:
1. Debian package has to be downloaded.
1. It's contents need to be extracted into the output directory.
1. ELF needs to be patched to not rely on FHS.
1. SystemD files need to be included from the original package.
1. Sandboxing the app is not going to work, because it needs read/write access to some parts of the system, which are global, for example, firewall.
1. When installed, user needs to be added to `nordvpn` group to be able to invoke `nordvpn` commands, due to socket permissions. Same as docker requires `docker` group.
1. Metadata has to be added to mark this as a non free package.

I'm still not sure how to test this derivation locally..
What I've done so far is `sudo nix-env -i -f default.nix`, but it does not place binaries in the path. SystemD files are also not detected.. Therefore I'm unable to see if this actually works before submitting code changes.

I was not able to run the daemon like described in the comments above:
```bash
./result/usr/sbin/nordvpnd

2020/12/31 20:14:17 [Info] Daemon has started
2020/12/31 20:14:17 Error on listening to UNIX domain socket: listen unix /run/nordvpn/nordvpnd.sock: bind: no such file or directory
```
and
```bash
./result/usr/bin/nordvpn status

Whoops! /run/nordvpn/nordvpnd.sock not found
```
which basically means that systemd does not create socket..

I've tried linking service and socket files manually, but it seems that I'm unable to do so..
```bash
sudo systemctl link result/usr/lib/systemd/system/*
Failed to link unit: File /etc/systemd/system/nordvpnd.service: Read-only file system
```
Here is how my current derivation looks like.
```bash
cat default.nix

{ pkgs ? import <nixpkgs> {} }:

with pkgs;

stdenv.mkDerivation {
    name = "nordvpn";

    src = fetchurl {
        url = "https://repo.nordvpn.com/deb/nordvpn/debian/pool/main/nordvpn_3.8.9_amd64.deb";
        sha256 = "7af59ef35c0f9c6bda3ad8cab1d962b340a7a030725e857413b28f9458c950b7";
    };

    nativeBuildInputs = [ dpkg ];

    phases = [ "unpackPhase" "installPhase" "fixupPhase" "distPhase" ];

    unpackPhase = "dpkg -x $src unpacked";

    installPhase = ''
        mkdir -p $out/usr
        cp -r unpacked/* $out/
        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/usr/bin/nordvpn
        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/usr/sbin/nordvpnd
    '';

    dontPatchShebangs = true;
    dontStrip = true;
    dontPatchELF = true;
    dontAutoPatchelf = true;
}
```
