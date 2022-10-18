From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation.oci-containers: follow podman-generated systemd units more closely
Date: Tue, 18 Oct 2022 18:53:19 +0000
Message-ID: <177406.rc998598968@nixpkgs.nixlore.dev>
In-Reply-To: <177406.rc997653309@nixpkgs.nixlore.dev>
References: <177406@nixpkgs.nixlore.dev> <177406.rc997653309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177406#discussion_r998598968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -313,6 +327,9 @@ let
>        # ExecReload = ...;
>        ###
>  
> +      Environment=if cfg.backend == "podman" then "PODMAN_SYSTEMD_UNIT=podman-${name}.service" else {};
> +      Type=if cfg.backend == "podman" then "notify" else {};
> +      NotifyAccess=if cfg.backend == "podman" then "all" else {};

Half done in 76e1e908c1cbcf54b5a328af6e62a483f0637a60 already
