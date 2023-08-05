From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sat, 05 Aug 2023 21:14:52 +0000
Message-ID: <241558.rc1285123760@nixpkgs.nixlore.dev>
In-Reply-To: <241558.rc1284071696@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.rc1284071696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1285123760
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -0,0 +1,200 @@
> [...]
> +    boto3
> +    # shap is needed as well, but breaks too often
> +  ];
> +
> +  # Add a pytest hook skipping tests that access network, marking them as "Expected fail" (xfail).
> +  # We additionally xfail FileNotFoundError, since the gradio devs often fail to upload test assets to pypi.
> +  preCheck = let
> +    conftestSkipNetworkErrors = writeText "conftest-network-xfail.py" ''

Okay I guess it's fine then, thank you for the explanation.
