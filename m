From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.json-schema-for-humans: 0.27.1 -> 0.31.0
Date: Sun, 07 Mar 2021 02:49:26 +0000
Message-ID: <115114.rc588962582@nixpkgs.nixlore.dev>
In-Reply-To: <115114.patch.ad874457e083@nixpkgs.nixlore.dev>
References: <115114@nixpkgs.nixlore.dev> <115114.patch.ad874457e083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115114#discussion_r588962582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
> @@ -1,42 +1,63 @@
> [...]
> +    pytestCheckHook
> +    hypothesis
> +  ];
>  
> -  checkInputs = [ black isort pytestCheckHook ];
> +  postPatch = ''
> +    # Circular dependency hypothesmith, https://github.com/Instagram/LibCST/issues/346
> +    substituteInPlace requirements-dev.txt --replace "hypothesmith>=0.0.4" ""

This is not required because hypothesmith is build without libcst tests. https://github.com/NixOS/nixpkgs/blob/a72f92cc89582f89d9f71ebaef04ae4bca47f3af/pkgs/top-level/python-packages.nix#L3113
