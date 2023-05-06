From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gonic: init
Date: Sat, 06 May 2023 16:49:48 +0000
Message-ID: <207106.rc1186720485@nixpkgs.nixlore.dev>
In-Reply-To: <207106.rc1057345607@nixpkgs.nixlore.dev>
References: <207106@nixpkgs.nixlore.dev> <207106.rc1057345607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207106#discussion_r1186720485
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
> @@ -0,0 +1,81 @@
> [...]
> +        BindReadOnlyPaths = [
> +          # gonic can access scrobbling services
> +          "${config.environment.etc."ssl/certs/ca-certificates.crt".source}:/etc/ssl/certs/ca-certificates.crt"
> +          builtins.storeDir
> +          cfg.settings.podcast-path
> +        ] ++ cfg.settings.music-path
> +        ++ lib.optional (cfg.settings ? tls-cert) cfg.settings.tls-cert
> +        ++ lib.optional (cfg.settings ? tls-key) cfg.settings.tls-key;

I think I found a solution that allows checking for null here - I do a null check and conditionally remove attributes when generating the final config
