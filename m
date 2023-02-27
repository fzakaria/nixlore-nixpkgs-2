From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teleport: 11.3.4 -> 12.0.2, reintroduce teleport_11
Date: Mon, 27 Feb 2023 07:33:33 +0000
Message-ID: <217852.rc1118370934@nixpkgs.nixlore.dev>
In-Reply-To: <217852.rc1118103305@nixpkgs.nixlore.dev>
References: <217852@nixpkgs.nixlore.dev> <217852.rc1118103305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217852#discussion_r1118370934
X-GitHub-Login: ymatsiuk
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

>Otherwise, I think it is conventional to not implicitly mess with `environment.systemPackages` if not necessary.

I can't agree here, even though I have no strong opinion on this, it feels natural to have tools provided by the package when you enable its service, especially if the package provides more than one binary necessary to interact with the running service.
