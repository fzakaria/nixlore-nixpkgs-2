From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Sun, 20 Sep 2020 11:59:36 +0000
Message-ID: <97372.rc491684525@nixpkgs.nixlore.dev>
In-Reply-To: <97372.r492190627@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.r492190627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r491684525
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/timescale-prometheus.nix b/nixos/modules/services/monitoring/timescale-prometheus.nix
> @@ -0,0 +1,294 @@
> [...]
> +    systemd.services.timescale-prometheus = {
> +
> +      description = "Timescale-Prometheus connector";
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ "postgresql.service" ];
> +      after = [ "postgresql.service" ];
> +
> +      environment = {

Do you need both environment variables and command line arguments? Seems redundant.
