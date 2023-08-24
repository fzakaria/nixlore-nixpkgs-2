From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdf2docx init
Date: Thu, 24 Aug 2023 04:19:27 +0000
Message-ID: <250929.rc1303781849@nixpkgs.nixlore.dev>
In-Reply-To: <250929.patch.8fa6057e77d4@nixpkgs.nixlore.dev>
References: <250929@nixpkgs.nixlore.dev> <250929.patch.8fa6057e77d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250929#discussion_r1303781849
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1191,7 +1191,13 @@ self: super: with self; {
> [...]
> -  paddlepaddle = callPackage ../development/python-modules/paddlepaddle { };
> +  paddlepaddle = callPackage ../development/python-modules/paddlepaddle {
> +    cudaSupport = pkgs.config.cudaSupport or false;
> +  };
> +
> +  paddlepaddle-gpu = callPackage ../development/python-modules/paddlepaddle {
> +    cudaSupport = true;
> +  };

I don't think we need to add the gpu version to the top level since it is properly available through nixpkgs.config.
