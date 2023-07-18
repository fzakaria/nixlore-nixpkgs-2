From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow-datasets: 4.8.2 -> 4.9.2
Date: Tue, 18 Jul 2023 16:35:29 +0000
Message-ID: <243010.rc1267034866@nixpkgs.nixlore.dev>
In-Reply-To: <243010.rc1266053149@nixpkgs.nixlore.dev>
References: <243010@nixpkgs.nixlore.dev> <243010.rc1266053149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243010#discussion_r1267034866
X-GitHub-Login: samuela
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

oftentimes `pytestCheckHook` will work even if upstream uses nose. it's not a guarantee but it does usually work
