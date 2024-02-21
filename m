From: "h3ndrik" <h3ndrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: 1.12.0 -> 1.15.0
Date: Wed, 21 Feb 2024 13:00:09 +0000
Message-ID: <246777.rc1497501850@nixpkgs.nixlore.dev>
In-Reply-To: <246777.patch.5c1ed3ad5a60@nixpkgs.nixlore.dev>
References: <246777@nixpkgs.nixlore.dev> <246777.patch.5c1ed3ad5a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246777#discussion_r1497501850
X-GitHub-Login: h3ndrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kasmweb/default.nix b/nixos/modules/services/web-apps/kasmweb/default.nix
> @@ -124,29 +124,20 @@ in
> [...]
> +        after = ["network-online.target"];
>          serviceConfig = {
>            Type = "oneshot";
>            ExecStart = pkgs.substituteAll {
>              src = ./initialize_kasmweb.sh;
>              isExecutable = true;
> -            binPath = lib.makeBinPath [ pkgs.docker pkgs.openssl pkgs.gnused ];
> +            binPath = lib.makeBinPath [ pkgs.docker pkgs.openssl pkgs.gnused pkgs.yq-go ];

Sorry, I'm not an expert. Does this specifically depend on the docker version of the binary? is there a way to depend on either docker or the podman compatibility docker command, whichever provides that docker command?
