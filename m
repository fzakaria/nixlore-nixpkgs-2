From: "wraithm" <wraithm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-dash-n-grab: init at 0.3.1
Date: Sat, 18 Feb 2023 02:25:05 +0000
Message-ID: <216905.rc1110512836@nixpkgs.nixlore.dev>
In-Reply-To: <216905.patch.92b71b5be970@nixpkgs.nixlore.dev>
References: <216905@nixpkgs.nixlore.dev> <216905.patch.92b71b5be970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216905#discussion_r1110512836
X-GitHub-Login: wraithm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana-dash-n-grab/default.nix b/pkgs/servers/monitoring/grafana-dash-n-grab/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.Version=${version}"
> +    "-X github.com/esnet/gdg/version.GitCommit=${src.rev}"
> +  ];
> +
> +  doCheck = false;

The test suite tries to communicate with a running version of grafana locally... It fails if you don't have grafana running.
