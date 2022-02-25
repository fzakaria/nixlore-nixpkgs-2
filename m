From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-contrib: 0.44.0 -> 0.45.1
Date: Fri, 25 Feb 2022 20:37:16 +0000
Message-ID: <161832.rc815135366@nixpkgs.nixlore.dev>
In-Reply-To: <161832.patch.46f8c78337c5@nixpkgs.nixlore.dev>
References: <161832@nixpkgs.nixlore.dev> <161832.patch.46f8c78337c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161832#discussion_r815135366
X-GitHub-Login: uri-canva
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

Nice catch, I had completely forgotten the old package had this too. I wonder why this isn't a problem in some versions but is in others.
