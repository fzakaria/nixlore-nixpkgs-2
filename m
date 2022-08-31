From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alertmanager-executor: init at unstable-2022-02-04 + module
Date: Wed, 31 Aug 2022 18:44:36 +0000
Message-ID: <189119.rc959908076@nixpkgs.nixlore.dev>
In-Reply-To: <189119.patch.00c4d9711556@nixpkgs.nixlore.dev>
References: <189119@nixpkgs.nixlore.dev> <189119.patch.00c4d9711556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189119#discussion_r959908076
X-GitHub-Login: azahi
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

We need more hardening here: syscall filtering, namespaces, umask and etc.
