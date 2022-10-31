From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Mon, 31 Oct 2022 23:26:11 +0000
Message-ID: <198113.rc1009952514@nixpkgs.nixlore.dev>
In-Reply-To: <198113.patch.ec673cd95922@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev> <198113.patch.ec673cd95922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#discussion_r1009952514
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -1241,6 +1239,14 @@ in {
>          assertion = cfg.provision.alerting.muteTimings.settings == null || cfg.provision.alerting.muteTimings.path == null;
>          message = "Cannot set both mute timings settings and mute timings path";
>        }
> +      {
> +        assertion = cfg.settings.security.admin_password == "admin";
> +        message = "The default adminstrator user named 'admin' uses the insecure default password 'admin'";

Perhaps point the user to the `services.grafana.settings.security.admin_password` option?
