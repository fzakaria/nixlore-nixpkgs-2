From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow-datasets: 4.8.2 -> 4.9.2
Date: Tue, 18 Jul 2023 05:57:18 +0000
Message-ID: <243010.rc1266260650@nixpkgs.nixlore.dev>
In-Reply-To: <243010.rc1266053149@nixpkgs.nixlore.dev>
References: <243010@nixpkgs.nixlore.dev> <243010.rc1266053149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243010#discussion_r1266260650
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwtypes/default.nix b/pkgs/development/python-modules/mwtypes/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeCheckInputs = [ nose ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    nosetests \
> +      -e "test_normalize_path_bad_extension" \
> +      -e "test_open_file"

`pytestCheckHook` and `disabledTests` only work for `pytest` tests and not `nosetests`.
I tried this at the beginning but it had no impact.
I was able to find other occurrences of such syntax in nixpkgs.
Example: https://github.com/NixOS/nixpkgs/blob/9037b917266c0c7d2d97998995815df86251f4ba/pkgs/development/python-modules/neo/default.nix#L33-L35
