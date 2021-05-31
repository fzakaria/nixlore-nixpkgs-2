From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/metricbeat: init
Date: Mon, 31 May 2021 18:05:06 +0000
Message-ID: <117379.rc642624018@nixpkgs.nixlore.dev>
In-Reply-To: <117379.patch.5699d027ecce@nixpkgs.nixlore.dev>
References: <117379@nixpkgs.nixlore.dev> <117379.patch.5699d027ecce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117379#discussion_r642624018
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/metricbeat.nix b/nixos/modules/services/monitoring/metricbeat.nix
> @@ -0,0 +1,152 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${cfg.package}/bin/metricbeat \
> +            -c ${settingsFormat.generate "metricbeat.yml" cfg.settings} \
> +            --path.data $STATE_DIRECTORY \
> +            --path.logs $LOGS_DIRECTORY \
> +            ;

what's the semicolon needed for?
