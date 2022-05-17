From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Tue, 17 May 2022 00:03:12 +0000
Message-ID: <171577.rc874248484@nixpkgs.nixlore.dev>
In-Reply-To: <171577.rc874183628@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev> <171577.rc874183628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r874248484
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +      pyopenssl
> +      service-identity
> +      requests
> +      objgraph
> +    ];
> +
> +  # skip tests because they require network access
> +  doCheck = false;

Yeah, but since pretty much all of them are networky (the point of this library is to automate browser things), `disabledTestPaths` would be looong.

As a simple smoke test I've added an import check.
