From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman API Service fails to start
Date: Thu, 06 Oct 2022 07:25:04 +0000
Message-ID: <194155.c1269480282@nixpkgs.nixlore.dev>
In-Reply-To: <194155@nixpkgs.nixlore.dev>
References: <194155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194155#issuecomment-1269480282
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `podman` from unstable (`4.2.1`) by adding this to my otherwise 22.05 `configuration.nix`:

```nix
nixpkgs.config.packageOverrides = pkgs: {
  podman = unstable.podman;
};
```

Getting the same error.

I'm guessing the problem is that the systemd unit (`/etc/systemd/user/podman.service`) doesn't contain the absolute path to the podman executable:

```
ExecStart=podman $LOGGING system service
```

As a workaround, I added the following to `/home/$USER/.config/systemd/user/podman.service.d/override.conf`:
```ini
[Service]
ExecStart=
ExecStart=/run/current-system/sw/bin/podman $LOGGING system service
```

After running `systemctl --user daemon-reload` and `systemctl --user restart podman.socket` the service starts.

Perhaps the systemd unit needs to be patched to contain the nix store path to podman?
