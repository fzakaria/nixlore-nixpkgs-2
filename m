From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-contrib: 0.44.0 -> 0.45.1
Date: Sat, 26 Feb 2022 14:30:08 +0000
Message-ID: <161832.rc815316483@nixpkgs.nixlore.dev>
In-Reply-To: <161832.rc815135366@nixpkgs.nixlore.dev>
References: <161832@nixpkgs.nixlore.dev> <161832.rc815135366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161832#discussion_r815316483
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/contrib.nix b/pkgs/tools/misc/opentelemetry-collector/contrib.nix
> @@ -1,24 +1,29 @@
> [...]
> +  vendorSha256 = "sha256-e33EV1DGpR3XL70sjfCSMeuOSyh334+AkHnE+vqHrh0=";
>  
>    subPackages = [ "cmd/otelcontribcol" ];
>  
> +  # CGO_ENABLED=0 required for mac - "error: 'TARGET_OS_MAC' is not defined, evaluates to 0"
> +  # https://github.com/shirou/gopsutil/issues/976
> +  CGO_ENABLED = if stdenv.isLinux then 1 else 0;
> +

I saw the contrib repo had some issues with the libraries it was pulling in so maybe it's related to that? :shrug:
