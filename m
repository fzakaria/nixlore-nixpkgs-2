From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prometheus-mail-exporter: support storing `passphrase` outside of the store, use umask when using envsubst
Date: Tue, 19 Jul 2022 15:44:22 +0000
Message-ID: <182104.rc924673517@nixpkgs.nixlore.dev>
In-Reply-To: <182104.patch.92bd77e85e02@nixpkgs.nixlore.dev>
References: <182104@nixpkgs.nixlore.dev> <182104.patch.92bd77e85e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182104#discussion_r924673517
X-GitHub-Login: bjornfor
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

I think mail-exporter.json is world readable here. (RuntimeDirectoryMode= defaults to 0755, and envsubst doesn't seem to change umask/perms.)

Run with umask 0077 or something?
