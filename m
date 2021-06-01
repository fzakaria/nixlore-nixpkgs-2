From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/metricbeat: init
Date: Tue, 01 Jun 2021 07:49:12 +0000
Message-ID: <117379.rc642863796@nixpkgs.nixlore.dev>
In-Reply-To: <117379.rc642624018@nixpkgs.nixlore.dev>
References: <117379@nixpkgs.nixlore.dev> <117379.rc642624018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117379#discussion_r642863796
X-GitHub-Login: roberth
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

It's for the backslash. This style of multi-line statement produces smaller diffs, making it easier to merge.
