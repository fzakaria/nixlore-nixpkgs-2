From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Thu, 03 Sep 2020 14:37:13 +0000
Message-ID: <96830.rc483028944@nixpkgs.nixlore.dev>
In-Reply-To: <96830.patch.b381aacbba16@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.patch.b381aacbba16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483028944
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
> @@ -0,0 +1,227 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.unifi-poller = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        Restart = "always";
> +        PrivateTmp = true;
> +        WorkingDirectory = /tmp;

"/tmp"; in this case it gets placed in the service file literally without any copying to the store, but this could lead to unpleasant accidents :)
