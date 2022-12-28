From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gonic: init
Date: Wed, 28 Dec 2022 09:18:56 +0000
Message-ID: <207106.rc1058186511@nixpkgs.nixlore.dev>
In-Reply-To: <207106.rc1057345607@nixpkgs.nixlore.dev>
References: <207106@nixpkgs.nixlore.dev> <207106.rc1057345607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207106#discussion_r1058186511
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

I've reverted this change; both null and empty string values create entries in the final config which we don't want.
