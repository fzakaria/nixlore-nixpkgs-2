From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent-metrics: init at 5.2.1, nixos/prometheus-buildkite-agent-exporter: init
Date: Thu, 15 Jul 2021 18:00:05 +0000
Message-ID: <130291.rc670692352@nixpkgs.nixlore.dev>
In-Reply-To: <130291.patch.88fb6d25d87f@nixpkgs.nixlore.dev>
References: <130291@nixpkgs.nixlore.dev> <130291.patch.88fb6d25d87f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130291#discussion_r670692352
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/buildkite-agent.nix b/nixos/modules/services/monitoring/prometheus/exporters/buildkite-agent.nix
> @@ -0,0 +1,63 @@
> [...]
> +      RuntimeDirectory = "buildkite-agent-metrics";
> +      ExecStart =
> +        let
> +          queues = concatStringsSep " " (map (q: "-queue ${q}") cfg.queues);
> +        in
> +        ''
> +          ${pkgs.buildkite-agent-metrics}/bin/buildkite-agent-metrics \
> +            -token "$(cat ${toString cfg.tokenPath})" \

It is actually dangerous to pass the token over argv, so let's set BUILDKITE_AGENT_TOKEN instead in the environment.
