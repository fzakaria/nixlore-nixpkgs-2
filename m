From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.json-schema-for-humans: 0.27.1 -> 0.31.0
Date: Sun, 07 Mar 2021 08:55:45 +0000
Message-ID: <115114.rc588996662@nixpkgs.nixlore.dev>
In-Reply-To: <115114.rc588962582@nixpkgs.nixlore.dev>
References: <115114@nixpkgs.nixlore.dev> <115114.rc588962582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115114#discussion_r588996662
X-GitHub-Login: fabaff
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

#114452 update libcst to 0.3.17. Thus, this PR can be compressed to two commit.
