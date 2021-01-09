From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Sat, 09 Jan 2021 00:28:55 +0000
Message-ID: <108745.rc554259959@nixpkgs.nixlore.dev>
In-Reply-To: <108745.rc553928102@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.rc553928102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r554259959
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/pomerium.nix b/nixos/modules/services/web-servers/pomerium.nix
> @@ -0,0 +1,665 @@
> [...]
> +  in mkIf cfg.enable {
> +    systemd.services.pomerium = {
> +      description = "Pomerium authenticating reverse proxy";
> +      wants = [ "network.target" ] ++ (optional (cfg.useACMEHost != null) "acme-finished-${cfg.useACMEHost}.target");
> +      after = [ "network.target" ] ++ (optional (cfg.useACMEHost != null) "acme-finished-${cfg.useACMEHost}.target");
> +      wantedBy = [ "multi-user.target" ];
> +      script = ''
> +        mkdir -p "/var/lib/pomerium/autocert"

pomerium.service: Failed at step STATE_DIRECTORY spawning /nix/store/7zzvi3pgn1ga7rqjmfp00hw2vpcy95g3-pomerium-0.11.1/bin/pomerium: File exists
