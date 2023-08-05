From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sat, 05 Aug 2023 21:03:54 +0000
Message-ID: <241558.rc1285123038@nixpkgs.nixlore.dev>
In-Reply-To: <241558.rc1284071696@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.rc1284071696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1285123038
X-GitHub-Login: pbsds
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

The plan is to generalize this pytest hook into a generic mkDerivation hook, i.e. `pytestXfailNetworkHook`, which works for any pytest-based project. It was written this way to make it work with any `conftest.py` source, even in cases where there are no `conftest.py` source already. Turning it into a patch would make this approach far less general and indicate that the code only applies only to gradio, which is does not.

If preferable I can move the python code into a separate file for this PR, but turning it into a patch would only make it less generic and turn it into a maintenance burden.
