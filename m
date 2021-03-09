From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire crashes - Command "modules" does not exist
Date: Tue, 09 Mar 2021 14:12:41 +0000
Message-ID: <115492.c793950755@nixpkgs.nixlore.dev>
In-Reply-To: <115492@nixpkgs.nixlore.dev>
References: <115492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115492#issuecomment-793950755
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The config seems fine. Is there any chance you're running pipewire 0.3.18 (due to an overlay, say) with a new NixOS module that expects 0.3.21 or greater?

I try to verify. Running as user:
```
ls -ld $(which pipewire)                                                                                                                                                                                                                                             /etc/nixos
lrwxrwxrwx 1 root root 72 Jan  1  1970 /run/current-system/sw/bin/pipewire -> /nix/store/a1zhla51z69dxc3ydw6j0nll1gkwnsni-pipewire-0.3.21/bin/pipewire
```

```
cat /etc/systemd/user/pipewire.service                                                                                                                                                                                                                 /etc/systemd/user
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
ExecStart=/nix/store/a1zhla51z69dxc3ydw6j0nll1gkwnsni-pipewire-0.3.21/bin/pipewire
Restart=on-failure
LimitMEMLOCK=131072

[Install]
Also=pipewire.socket
WantedBy=default.target
```
