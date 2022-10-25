From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Tue, 25 Oct 2022 11:41:03 +0000
Message-ID: <197613.rc1004378712@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1003815439@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1003815439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1004378712
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -0,0 +1,165 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.coder = let
> +      # see https://github.com/coder/coder/issues/4731
> +      pgCtl = pkgs.writeScript "pg_ctl" ''
> +        #!${pkgs.bash}/bin/bash
> +
> +        exec ${pkgs.postgresql_14}/bin/pg_ctl "$@" -o '--unix_socket_directories=${cfg.homeDir}'

coder has embeeded postgres support. I will remove it because its soo uggly 😂
