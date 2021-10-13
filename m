From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/docker: add daemon.settings option
Date: Wed, 13 Oct 2021 21:16:47 +0000
Message-ID: <141549.rc728453887@nixpkgs.nixlore.dev>
In-Reply-To: <141549.patch.f085d82ce059@nixpkgs.nixlore.dev>
References: <141549@nixpkgs.nixlore.dev> <141549.patch.f085d82ce059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549#discussion_r728453887
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -219,6 +229,19 @@ in
>          { assertion = cfg.enableNvidia -> config.hardware.opengl.driSupport32Bit or false;
>            message = "Option enableNvidia requires 32bit support libraries";
>          }];
> +
> +      virtualisation.docker.daemon.settings = {
> +        group = mkDefault "docker";
> +        hosts = mkDefault [ "fd://" ];

IIRC this is quite specific to our systemd service, with socket activation. I don't think this should be set lightly either.
```suggestion
        hosts = [ "fd://" ];
```
