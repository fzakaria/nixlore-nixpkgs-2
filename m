From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teleport: 11.3.4 -> 12.0.2, reintroduce teleport_11
Date: Sun, 26 Feb 2023 15:15:03 +0000
Message-ID: <217852.rc1118103305@nixpkgs.nixlore.dev>
In-Reply-To: <217852.patch.31b5597cbdf3@nixpkgs.nixlore.dev>
References: <217852@nixpkgs.nixlore.dev> <217852.patch.31b5597cbdf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217852#discussion_r1118103305
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -74,14 +82,14 @@ in
>    };
>  
>    config = mkIf config.services.teleport.enable {
> -    environment.systemPackages = [ pkgs.teleport ];
> +    environment.systemPackages = [ cfg.package ];

@ymatsiuk, you originally introduced the module: is this line required at all? If the service needs `teleport` in PATH (e.g. to re-exec itself), we could add it to the systemd unit path. Otherwise, I think it is conventional to not implicitly mess with `environment.systemPackages` if not necessary.
