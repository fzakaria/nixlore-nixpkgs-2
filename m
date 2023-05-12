From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-contrib: 0.66.0 -> 0.76.1
Date: Fri, 12 May 2023 13:13:59 +0000
Message-ID: <230746.rc1192358619@nixpkgs.nixlore.dev>
In-Reply-To: <230746.patch.c1519635ae36@nixpkgs.nixlore.dev>
References: <230746@nixpkgs.nixlore.dev> <230746.patch.c1519635ae36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230746#discussion_r1192358619
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/contrib.nix b/pkgs/tools/misc/opentelemetry-collector/contrib.nix
> @@ -2,28 +2,45 @@
> [...]
>  
> -  subPackages = [ "cmd/otelcontribcol" ];
> +  # there is a nested go.mod
> +  sourceRoot = "source/cmd/otelcontribcol";
>  
>    # CGO_ENABLED=0 required for mac - "error: 'TARGET_OS_MAC' is not defined, evaluates to 0"
>    # https://github.com/shirou/gopsutil/issues/976
>    CGO_ENABLED = if stdenv.isLinux then 1 else 0;

This bit looks interesting because the gopls dependency for m1 mac that was causing issues for us in non `-contrib` requires `GCO_ENABLED = 1`

Also I'm suprised we've not seen that aarch64-darwin failure here like non `-contrib`
