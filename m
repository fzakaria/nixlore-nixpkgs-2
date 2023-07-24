From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opentelemetry additions
Date: Mon, 24 Jul 2023 12:47:29 +0000
Message-ID: <245028.rc1272216679@nixpkgs.nixlore.dev>
In-Reply-To: <245028.patch.f715dc8af275@nixpkgs.nixlore.dev>
References: <245028@nixpkgs.nixlore.dev> <245028.patch.f715dc8af275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245028#discussion_r1272216679
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    opentelemetry-api
> +    opentelemetry-instrumentation
> +    opentelemetry-sdk
> +    opentelemetry-semantic-conventions
> +    wrapt
> +  ];

```suggestion
  ];
  
  passthru.optional-dependencies = {
    instruments = [ grpcio ];
  };
```
