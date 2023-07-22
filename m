From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sat, 22 Jul 2023 15:30:01 +0000
Message-ID: <241537.rc1271309914@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1270986171@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1270986171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1271309914
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +        rm Orange/tests/test_url_reader.py # uses network
> +        rm Orange/tests/test_ada_boost.py # broken: The 'base_estimator' parameter of AdaBoostRegressor must be an object implementing 'fit' and 'predict' or a str among {'deprecated'}. Got None instead.
> +      '';
> +
> +      checkPhase = ''
> +        runHook preCheck
> +        ${python.interpreter} -m unittest -b -v ./Orange/**/test*.py

But I think because of a suggestion the recursive flag of that chmod is wrong

Served as a double check lol
