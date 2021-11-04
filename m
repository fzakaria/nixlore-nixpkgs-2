From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Thu, 04 Nov 2021 12:14:48 +0000
Message-ID: <144455.rc742778425@nixpkgs.nixlore.dev>
In-Reply-To: <144455.patch.acf17b3b4b2d@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.patch.acf17b3b4b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r742778425
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
> @@ -0,0 +1,83 @@
> [...]
> +      SystemCallArchitectures=native
> +      LockPersonality=yes
> +      MemoryDenyWriteExecute=yes
> +      RestrictRealtime=yes
> +
> +      [Install]
> +      WantedBy=multi-user.target
> +    '';

If you drop the `package` option you don't need this (except for the `WantedBy` bit).
```suggestion
    systemd.services.twingate.wantedBy = [ "multi-user.target" ];
```

Why? https://github.com/NixOS/nixpkgs/issues/81138

FYI, so you know, if you want to override the `ExecStart` you do it like this:
```
    systemd.services.twingate.serviceConfig = [ "" "${cfg.package}/bin/twingated /etc/twingate/config.json" ];
```
