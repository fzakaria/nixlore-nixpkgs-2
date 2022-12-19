From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dmarc-metrics-exporter: 0.6.1 -> 0.8.0
Date: Mon, 19 Dec 2022 23:07:20 +0000
Message-ID: <206523.rc1052718222@nixpkgs.nixlore.dev>
In-Reply-To: <206523.patch.8ec25c79d3e1@nixpkgs.nixlore.dev>
References: <206523@nixpkgs.nixlore.dev> <206523.patch.8ec25c79d3e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206523#discussion_r1052718222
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

shouldn't be necessary once https://github.com/NixOS/nixpkgs/pull/206834 is merged
