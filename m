From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opentelemetry additions
Date: Mon, 24 Jul 2023 12:55:36 +0000
Message-ID: <245028.rc1272225863@nixpkgs.nixlore.dev>
In-Reply-To: <245028.patch.3af1d0e0c495@nixpkgs.nixlore.dev>
References: <245028@nixpkgs.nixlore.dev> <245028.patch.3af1d0e0c495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245028#discussion_r1272225863
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "open-telemetry";
> +    repo = "opentelemetry-python-contrib";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-HFDebR3d1osFAIlNuIbs5s+uPeTTJ1xkz+BpE5BpciU=";
> +    sparseCheckout = [ "/instrumentation/${pname}" ];
> +  } + "/instrumentation/${pname}";

```suggestion
  };
  
  sourceRoot = "source/instrumentation${pname}";
```
How about using `sourceRoot`?
