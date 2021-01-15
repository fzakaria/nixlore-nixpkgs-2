From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Fri, 15 Jan 2021 22:26:49 +0000
Message-ID: <101864.c761230342@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-761230342
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bash script that does the bind mounting won't work in it's current implementation for nordvpn. You can see my post for an explanation. Nordvpn needs write access for `/var/lib/nordvpn/data/settings.dat`. To give it write access you'd need to use a bind mount to the host system, which won't work because the nordvpn has a `var` in it's unpackaged directory. I have the following solution to just get nordvpn working, it is ugly but at least I can use the VPN. I ran the following commands as root:

1. create nordvpn.nix
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs;
stdenv.mkDerivation {
    name = "nordvpn";

    src = fetchurl {
      url = "https://repo.nordvpn.com/deb/nordvpn/debian/pool/main/nordvpn_3.8.8_amd64.deb";
      sha256 = "0v6r3wwnsk5pdjr188nip3pjgn1jrn5pc5ajpcfy6had6b3v4dwm";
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

}
```
2. Make sure `networking.firewall.enable = false;` but you have `iptables` installed. Something with the generated rules messes with nordvpn and I don't know how to figure out exactly what the issue is but I had to do this or when I tried to connect it would just kill my internet connection.
3. `nix-build nordvpn` to build the package. For readers unfamiliar this will create the `result` directory with the files.
4. `cp -r result/var/lib/nordvpn /var/lib/nordvpn` I just manually copy these files to my host system.
5. in terminal 1 run `./result/usr/sbin/nordvpnd` to start the daemon. This command might complain about `listen unix /run/nordvpn/nordvpnd.sock:` in which case you just need to `mkdir /run/nordvpn`
6. In terminal 2 run `./result/usr/bin/nordvpn login` to get access to your account.
7. In terminal 2 run `./result/usr/bin/nordvpn set technology nordlynx` to set the technology to nordlynx. I've tried adding the patchelf command on the `/var/lib/nordvpn/openvpn` file but it didn't change the outcome for me. I couldn't get the service to ever start with openvpn only nordlynx.
8. In terminal 2 run `./result/usr/bin/nordvpn connect`

This will get you a Frankenstein version of Nordvpn working, it's ugly but I haven't seen any other way to get NordLynx working on NixOS.
