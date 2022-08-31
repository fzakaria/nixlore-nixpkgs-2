From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alertmanager-executor: init at unstable-2022-02-04 + module
Date: Wed, 31 Aug 2022 22:10:11 +0000
Message-ID: <189119.rc960065263@nixpkgs.nixlore.dev>
In-Reply-To: <189119.rc959908076@nixpkgs.nixlore.dev>
References: <189119@nixpkgs.nixlore.dev> <189119.rc959908076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189119#discussion_r960065263
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/alertmanager-executor.nix b/nixos/modules/services/monitoring/alertmanager-executor.nix
> @@ -0,0 +1,70 @@
> [...]
> +      description = "Execute command based on Prometheus alerts";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.alertmanager-executor}/bin/prometheus-am-executor -v -f ${settingsFormat.generate "executor.yaml" cfg.settings}";
> +        User = cfg.user;
> +        Group = cfg.group;
> +      };

I've added some hardening options in [781541d](https://github.com/NixOS/nixpkgs/pull/189119/commits/781541d1c526b19c484f31b0020a9c75902f30b4). We can't know what NixOS users will configure as the commands to be executed so it's not possible to come up with the single set of options, though I suppose it's better to be overly restrictive and let the users override individual options in their config.
