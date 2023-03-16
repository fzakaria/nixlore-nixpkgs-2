From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/minio: gracefully handle root credentials file
Date: Thu, 16 Mar 2023 14:12:45 +0000
Message-ID: <221096.rc1138740125@nixpkgs.nixlore.dev>
In-Reply-To: <221096.rc1137743402@nixpkgs.nixlore.dev>
References: <221096@nixpkgs.nixlore.dev> <221096.rc1137743402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221096#discussion_r1138740125
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -96,29 +96,59 @@ in
> [...]
> -      };
> -    };
> +    }
> +
> +      (lib.mkIf (cfg.rootCredentialsFile != null) {
> +        services.minio.unitConfig.ConditionPathExists = cfg.rootCredentialsFile;
> +
> +        paths.minio-root-credentials = {

Ok will do. I'm wondering now if there's a better way to restart or reload the service. Do you know if there's some better systemd directive to use?
