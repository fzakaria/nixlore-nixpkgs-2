From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-contrib: 0.66.0 -> 0.76.1
Date: Sat, 13 May 2023 02:27:50 +0000
Message-ID: <230746.rc1192902594@nixpkgs.nixlore.dev>
In-Reply-To: <230746.rc1192358619@nixpkgs.nixlore.dev>
References: <230746@nixpkgs.nixlore.dev> <230746.rc1192358619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230746#discussion_r1192902594
X-GitHub-Login: uri-canva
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

That's quite surprising, as I'd expect `opentelemetry-collector-contrib` to need a superset of the dependencies of `opentelemetry-collector`. Anyway if it builds correctly I wouldn't worry too much about it.
