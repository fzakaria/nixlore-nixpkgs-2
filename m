From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prometheus-mail-exporter: support storing `passphrase` outside of the store, use umask when using envsubst
Date: Wed, 20 Jul 2022 18:31:32 +0000
Message-ID: <182104.rc925938222@nixpkgs.nixlore.dev>
In-Reply-To: <182104.rc924673517@nixpkgs.nixlore.dev>
References: <182104@nixpkgs.nixlore.dev> <182104.rc924673517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182104#discussion_r925938222
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mail.nix b/nixos/modules/services/monitoring/prometheus/exporters/mail.nix
> @@ -162,13 +171,16 @@ in
>    serviceOpts = {
>      serviceConfig = {
>        DynamicUser = false;
> +      EnvironmentFile = mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
> +      RuntimeDirectory = "prometheus-mail-exporter";
> +      ExecStartPre = [
> +        "${pkgs.envsubst}/bin/envsubst -i ${configFile} -o \${RUNTIME_DIRECTORY}/mail-exporter.json"

I could've sworn that the permissions for runtime and state directories were more restrictive. Fixed it, also applied the same fix for ldap-proxy and mxisd where I made the same mistake previously.
