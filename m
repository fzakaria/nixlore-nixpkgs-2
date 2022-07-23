From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The protonvpn-cli reconnect service fails on start
Date: Sat, 23 Jul 2022 16:30:38 +0000
Message-ID: <182071.c1193151598@nixpkgs.nixlore.dev>
In-Reply-To: <182071@nixpkgs.nixlore.dev>
References: <182071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182071#issuecomment-1193151598
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until now I could take a closer look at this issue. Checking the content of the service file (currently from 3.11.0, but the functionality is similar on any version being built):

```
> cat /home/hamadare/.config/systemd/user/protonvpn_reconnect.service

# v3.11.0

[Unit]
Description=Proton VPN Reconnector

[Service]
ExecStart=/nix/store/553d7c4xcwp9j1a1gb9cb1s9ry3x1pi9-python3-3.9.13/bin/python3.9 /nix/store/s81il9wdkl30iji64hvhk8b1mfxm40zm-python3.9-protonvpn-nm-lib-3.11.0/lib/python3.9/site-packages/protonvpn_nm_lib/daemon/dbus_daemon_reconnector.py
```

My guess is that as this is using the Python separately, it is not picking the propagated build inputs from the protonvpn-nm-lib package somehow, because as you can see below, it is there (first one):

```
cat /nix/store/36ycpnh736p0czixqri2gshhg27dvxpk-python3.10-protonvpn-nm-lib-3.10.0/nix-support/propagated-build-inputs
/nix/store/3v4ffcb0jszfhl54ayw4rkfbri3hq3g1-python3.10-dbus-python-1.2.18-dev /nix/store/kmwrl75mfcq6mnv6gffz1dm40f6xf431-python3.10-distro-1.7.0 /nix/store/25zqdhcncrz4p38z6ih4gdc111mch6sk-python3.10-Jinja2-3.1.2 /nix/store/60yaizc6ggb89bh0bvc58ihmbwpr4xzm-python3.10-keyring-23.6.0 /nix/store/47mlqa858ljjai3qpl9iw6yzc6jvkxri-python3.10-proton-client-0.7.1 /nix/store/f37zi0mnmmdx9r6lifwqw3sgbd77g1as-python3.10-pygobject-3.42.1-dev /nix/store/v0x19hrdfpnfsv7z5sljds9j9c3z1ifm-python3.10-pyxdg-0.27 /nix/store/90n0lxbnflljjvkryr423x12czz2iddb-python3.10-systemd-234 /nix/store/43g531pxivh5afgbs9ikdh5bkf5sp835-ncurses-6.3-p20220507-dev /nix/store/n8rp1sdc4303g38vsbrwhcl1gqij0kzz-networkmanager-1.38.2-dev /nix/store/8ld33g4b3v7nqxp0gznd155xc7zp2n6d-systemd-250.4-dev /nix/store/xz432xs7qjpkzl1nfanmqlnslclqx76w-xdg-utils-unstable-2020-10-21 /nix/store/ddhcwc8k9ma093n5vlpa9l617p4q2cax-python3-3.10.5
```

I will check if there are any examples where the service is rewritten to handle this.
