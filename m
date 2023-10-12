From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.{jaxtyping,equinox}: update
Date: Thu, 12 Oct 2023 00:51:44 +0000
Message-ID: <260532.rc1355921922@nixpkgs.nixlore.dev>
In-Reply-To: <260532.patch.ffaeba5deea7@nixpkgs.nixlore.dev>
References: <260532@nixpkgs.nixlore.dev> <260532.patch.ffaeba5deea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260532#discussion_r1355921922
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/equinox/default.nix b/pkgs/development/python-modules/equinox/default.nix
> @@ -35,9 +36,17 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  # Those tests are failing upstream too.
> +  # Relevant issue: https://github.com/patrick-kidger/equinox/issues/551
> +  pytestFlagsArray = [
> +    "--deselect=tests/test_nn.py::test_layer_norm"
> +    "--deselect=tests/test_while_loop.py::test_nested_loops"
> +  ];

why not use `disabledTests = [...];`?
