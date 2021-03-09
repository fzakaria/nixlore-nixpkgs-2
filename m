From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire crashes - Command "modules" does not exist
Date: Tue, 09 Mar 2021 14:20:35 +0000
Message-ID: <115492.c793960301@nixpkgs.nixlore.dev>
In-Reply-To: <115492@nixpkgs.nixlore.dev>
References: <115492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115492#issuecomment-793960301
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Omg. Ok, here we go - pipewire 3.18 found ... :
```
systemctl --user cat pipewire                                                                                                                                                                                                                                        /etc/nixos
# /nix/store/sl82a2fpsyn7ihjp0lp67p7f4k5sp5dh-pipewire-0.3.18/share/systemd/user/pipewire.service
[Unit]
Description=Multimedia Service

# We require pipewire.socket to be active before starting the daemon, because
# while it is possible to use the service without the socket, it is not clear
# why it would be desirable.
#
# A user installing pipewire and doing `systemctl --user start pipewire`
# will not get the socket started, which might be confusing and problematic if
# the server is to be restarted later on, as the client autospawn feature
# might kick in. Also, a start of the socket unit will fail, adding to the
# confusion.
#
# After=pipewire.socket is not needed, as it is already implicit in the
# socket-service relationship, see systemd.socket(5).
Requires=pipewire.socket

[Service]
Type=simple
ExecStart=/nix/store/sl82a2fpsyn7ihjp0lp67p7f4k5sp5dh-pipewire-0.3.18/bin/pipewire
Restart=on-failure

[Install]
Also=pipewire.socket
WantedBy=default.target

# /nix/store/bgx0rd76g3b9dxhizj3bqm58v9jjv23p-user-units/pipewire.service.d/overrides.conf
[Unit]
BindsTo=dbus.service

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/g6yjvan3vsb0brxc5x66nzm1hzfh4yjq-glibc-locales-2.32-37/lib/locale/locale-archive"
Environment="PATH=/nix/store/w21pgi6691202iafl0cnr7hk6wvvdz3n-coreutils-8.32/bin:/nix/store/70qfzyc5hmvssj7d0dqkqhn827xwgmy3-findutils-4.7.0/bin:/nix/store/3mx947xcmsyk79izqc8ifv31qafp80pc-gnugrep-3.6/bin:/nix/store/n0516fv7vwjbl41nl4q58w9si80ab93i-gnused-4.8/bin:/nix/store/4712fsjq>
Environment="PIPEWIRE_CONFIG_FILE=/nix/store/pfrnpi2dmj6flh04bcah147wkw7fc3xf-pipewire.conf"
Environment="PIPEWIRE_LINK_PASSIVE=1"
Environment="TZDIR=/nix/store/kzywnca37s1hav4cb950v0c6255nimys-tzdata-2020f/share/zoneinfo"
```

But how is this possible? Where does this user service come from? It's not in /etc/systemd 
I rebooted after switching configuration. I expect, that he user services will be the ones of the current configuration after reboot?

I probably have to reboot after removing the symlinks under `.config/systemd/user/` ?
