From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.openllm: init at 0.2.22
Date: Sat, 02 Sep 2023 11:37:46 +0000
Message-ID: <249128.rc1313812280@nixpkgs.nixlore.dev>
In-Reply-To: <249128.rc1294132476@nixpkgs.nixlore.dev>
References: <249128@nixpkgs.nixlore.dev> <249128.rc1294132476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249128#discussion_r1313812280
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openllm/default.nix b/pkgs/development/python-modules/openllm/default.nix
> @@ -0,0 +1,194 @@
> [...]
> +    hatch-fancy-pypi-readme
> +    hatch-vcs
> +    hatchling
> +    pythonRelaxDepsHook
> +  ];
> +
> +  pythonRemoveDeps = [
> +    "cuda-python"

If we include cuda-python, openllm will depend on cuda, which will disadvantage CI and caching.
