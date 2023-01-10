From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai: 0.25.0 -> 0.26.1
Date: Tue, 10 Jan 2023 15:36:20 +0000
Message-ID: <209934.rc1065934161@nixpkgs.nixlore.dev>
In-Reply-To: <209934@nixpkgs.nixlore.dev>
References: <209934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209934#discussion_r1065934161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17886,7 +17886,11 @@ with pkgs;
> [...]
>    omniorb = callPackage ../development/tools/omniorb { };
>  
> -  openai = with python3Packages; toPythonApplication openai;
> +  openai = with python3Packages; toPythonApplication (openai.overridePythonAttrs (old: {
> +    propagatedBuildInputs = old.propagatedBuildInputs ++ builtins.attrValues {
> +      inherit (openai.optional-dependencies) embeddings wandb;
> +    };
> +  }));

This should be one by default without an overwrite.
