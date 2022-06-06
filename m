From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman: Add support for rootless sockets
Date: Mon, 06 Jun 2022 14:20:01 +0000
Message-ID: <137212.c1147501765@nixpkgs.nixlore.dev>
In-Reply-To: <137212@nixpkgs.nixlore.dev>
References: <137212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137212#issuecomment-1147501765
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm willing to work on this, but will just need some guidance. It seems I'll need to:
> 
>     * Add a `rootlessSocket.enable` [option](https://github.com/NixOS/nixpkgs/blob/e42f06f93fa5ffda66250d2a3a2d993ba78b32c2/nixos/modules/virtualisation/podman/default.nix#L54)
> 
>     * Conditionally create a [systemd](https://github.com/NixOS/nixpkgs/blob/e42f06f93fa5ffda66250d2a3a2d993ba78b32c2/nixos/modules/virtualisation/podman/default.nix#L149-L154) which will need run as the user

It seems that the user service already exists but don’t uses the podman executable path (`systemctl --user cat podman.service`)

> 
> Not sure if I missed anything?
> 
> It is possible to manually create a user socket by running the following command as the user:
> 
> ```
> podman system service --time=0 unix:///tmp/podman.sock
> ```

The `podman.socket` user target creates a socket in the user runtime directory: `$XDG_RUNTIME_DIR/podman/podman.socket`. (`systemctl --user cat podman.socket`)

--- 

I got it to work by adding the following in my `configuration.nix`:

```
  systemd.user.services.podman.serviceConfig = {
    ExecStart = [
      ""
      "${config.virtualisation.podman.package}/bin/podman $LOGING system service"
    ];
  };
  systemd.user.sockets.podman = {
      enable= true;
      wantedBy = ["sockets.target"];
  };
```

I’m not using nixos for very long. Therefore, I don’t know if this is the best way to activate it and if all options are needed. 
Should it be enabled when the podman virtualisation is enabled or as an option ? As an user I thought that enabling `virtualisation.podman` would enable user sockets.
