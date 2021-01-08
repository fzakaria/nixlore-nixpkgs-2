From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Fri, 08 Jan 2021 13:57:31 +0000
Message-ID: <108745.rc553957566@nixpkgs.nixlore.dev>
In-Reply-To: <108745.rc553928784@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.rc553928784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r553957566
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/pomerium.nix b/nixos/modules/services/web-servers/pomerium.nix
> @@ -0,0 +1,665 @@
> [...]
> +      wants = [ "network.target" ] ++ (optional (cfg.useACMEHost != null) "acme-finished-${cfg.useACMEHost}.target");
> +      after = [ "network.target" ] ++ (optional (cfg.useACMEHost != null) "acme-finished-${cfg.useACMEHost}.target");
> +      wantedBy = [ "multi-user.target" ];
> +      script = ''
> +        mkdir -p "/var/lib/pomerium/autocert"
> +        if [[ -v CREDENTIALS_DIRECTORY ]]; then
> +          cd "$CREDENTIALS_DIRECTORY"
> +        fi

I think I tried that and it didn't work because systemd didn't substitute CREDENTIALS_DIRECTORY properly.
