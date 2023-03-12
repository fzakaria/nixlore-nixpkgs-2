From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] promscale: 0.10.0 -> 0.17.0
Date: Sun, 12 Mar 2023 14:31:04 +0000
Message-ID: <220812.rc1133265727@nixpkgs.nixlore.dev>
In-Reply-To: <220812.patch.4e6ddd0c15d6@nixpkgs.nixlore.dev>
References: <220812@nixpkgs.nixlore.dev> <220812.patch.4e6ddd0c15d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220812#discussion_r1133265727
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/promscale/default.nix b/pkgs/servers/monitoring/prometheus/promscale/default.nix
> @@ -7,28 +7,27 @@
> [...]
>      "-s"
>      "-w"
>      "-X github.com/timescale/promscale/pkg/version.Version=${version}"
>      "-X github.com/timescale/promscale/pkg/version.CommitHash=${src.rev}"
>    ];
> -
> +  preBuild = ''
> +    # main module (github.com/timescale/promscale) does not contain package github.com/timescale/promscale/migration-tool/cmd/prom-migrator

I don't understand this comment.
