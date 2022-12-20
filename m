From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dmarc-metrics-exporter: 0.6.1 -> 0.8.0
Date: Tue, 20 Dec 2022 11:51:54 +0000
Message-ID: <206523.rc1053232290@nixpkgs.nixlore.dev>
In-Reply-To: <206523.rc1052718222@nixpkgs.nixlore.dev>
References: <206523@nixpkgs.nixlore.dev> <206523.rc1052718222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206523#discussion_r1053232290
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/dmarc-metrics-exporter/default.nix b/pkgs/servers/monitoring/prometheus/dmarc-metrics-exporter/default.nix
> @@ -1,28 +1,33 @@
> [...]
>  
> +  pythonRelaxDeps = true;
> +
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace 'uvicorn = {extras = ["standard"], version = "^0.15.0"}' 'uvicorn = {version = "^0.15.0"}' \
> -      --replace '"^' '">='
> +      --replace 'uvicorn = {extras = ["standard"],' 'uvicorn = {' \

You can remove `postPatch` now.
