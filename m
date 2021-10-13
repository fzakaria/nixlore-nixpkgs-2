From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/docker: add daemon.settings option
Date: Wed, 13 Oct 2021 21:14:11 +0000
Message-ID: <141549.rc728452340@nixpkgs.nixlore.dev>
In-Reply-To: <141549.patch.f085d82ce059@nixpkgs.nixlore.dev>
References: <141549@nixpkgs.nixlore.dev> <141549.patch.f085d82ce059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549#discussion_r728452340
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -219,6 +229,19 @@ in
> [...]
> +        group = mkDefault "docker";
> +        hosts = mkDefault [ "fd://" ];
> +        log-driver = mkDefault cfg.logDriver;
> +        storage-driver = mkIf (cfg.storageDriver != null) (mkDefault cfg.storageDriver);
> +        live-restore = mkDefault cfg.liveRestore;
> +        runtimes = mkIf cfg.enableNvidia {
> +          nvidia = {
> +            path = mkDefault "${pkgs.nvidia-docker}/bin/nvidia-container-runtime";

I don't know if this should be `default`. Interfering with `enableNvidia` should require a `mkForce`.
