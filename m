From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Fri, 21 May 2021 05:48:47 +0000
Message-ID: <123841.rc636651832@nixpkgs.nixlore.dev>
In-Reply-To: <123841.patch.52844efcd670@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev> <123841.patch.52844efcd670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#discussion_r636651832
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -111,14 +184,50 @@ in
> [...]
> +        '') ];
> +
> +      systemd.tmpfiles.rules =
> +        lib.optionals cfg.dockerSocket.enable [
> +          "L! /run/docker.sock - - - - /run/podman/podman.sock"
> +        ];
> +
> +      services.ghostunnel = lib.mkIf cfg.networkSocket.enable {

Why is the `ghostunnel` stuff here and in the test, seems odd to add have the implementation of a specific proxy in the podman module. Can't it live somewhere else?
