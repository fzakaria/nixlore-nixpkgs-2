From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: support nginx
Date: Fri, 09 Jun 2023 12:41:21 +0000
Message-ID: <232536.rc1224249566@nixpkgs.nixlore.dev>
In-Reply-To: <232536.patch.02a9f9de4992@nixpkgs.nixlore.dev>
References: <232536@nixpkgs.nixlore.dev> <232536.patch.02a9f9de4992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232536#discussion_r1224249566
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -140,6 +141,50 @@ in
>          };
>        };
>  
> +      services.nginx = mkIf cfg.nginx.enable {
> +        enable = mkDefault true;
> +        virtualHosts."${cfg.settings.hostname}" = {

I was looking for this feature, and my use case involves `forceSSL = true` and `enableACME = true` in the virtual host configuration for lemmy.

I am not knowledgeable with Nix but would it be possible with this code?
