From: "chesedo" <chesedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman: Add support for rootless sockets
Date: Thu, 26 May 2022 10:27:27 +0000
Message-ID: <137212.c1138387706@nixpkgs.nixlore.dev>
In-Reply-To: <137212@nixpkgs.nixlore.dev>
References: <137212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137212#issuecomment-1138387706
X-GitHub-Login: chesedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm willing to work on this, but will just need some guidance. It seems I'll need to:
-  Add a `rootlessSocket.enable` [option](https://github.com/NixOS/nixpkgs/blob/e42f06f93fa5ffda66250d2a3a2d993ba78b32c2/nixos/modules/virtualisation/podman/default.nix#L54)
- Conditionally create a [systemd](https://github.com/NixOS/nixpkgs/blob/e42f06f93fa5ffda66250d2a3a2d993ba78b32c2/nixos/modules/virtualisation/podman/default.nix#L149-L154) which will need run as the user 

Not sure if I missed anything?

It is possible to manually create a user socket by running the following command as the user:
```
podman system service --time=0 unix:///tmp/podman.sock
```
