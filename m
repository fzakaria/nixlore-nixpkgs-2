From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.hyperpyyaml: fix
Date: Wed, 20 Sep 2023 14:10:00 +0000
Message-ID: <256286.rc1331697480@nixpkgs.nixlore.dev>
In-Reply-To: <256286.patch.9dcf79c2443a@nixpkgs.nixlore.dev>
References: <256286@nixpkgs.nixlore.dev> <256286.patch.9dcf79c2443a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256286#discussion_r1331697480
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyperpyyaml/default.nix b/pkgs/development/python-modules/hyperpyyaml/default.nix
> @@ -18,6 +20,23 @@ buildPythonPackage rec {
> [...]
>  
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "ruamel.yaml"
> +  ];

These should be no longer required as the constraints are already relaxed in the patch?
