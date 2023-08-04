From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Fri, 04 Aug 2023 07:18:13 +0000
Message-ID: <241558.rc1284071696@nixpkgs.nixlore.dev>
In-Reply-To: <241558.patch.c11849c760e4@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.patch.c11849c760e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1284071696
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

I think this should be a patch since it gets appended to a existing source file.

so probably something like this. 
```
# Add a pytest hook skipping tests that access network, marking them as "Expected fail" (xfail).
# We additionally xfail FileNotFoundError, since the gradio devs often fail to upload test assets to pypi.
patches = [
  ./conftest-skip-network-errors.patch
];
```

there is currently a WIP pr describing how we should handle patches, it's obviously not a rule since it's not merged yet but might give you pointers in the right direction. #246766
