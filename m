From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Thu, 10 Aug 2023 08:41:00 +0000
Message-ID: <203093.rc1289775197@nixpkgs.nixlore.dev>
In-Reply-To: <203093.rc1286395039@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev> <203093.rc1286395039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#discussion_r1289775197
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylatex/default.nix b/pkgs/development/python-modules/pylatex/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    withMatrices = [ numpy ];
> +    withQuantities = [ numpy quantities ];
> +  };
> +
> +  propagatedBuildInputs = [ ordered-set ] ++
> +    passthru.optional-dependencies.withMatplotlib ++
> +    passthru.optional-dependencies.withMatrices ++
> +    passthru.optional-dependencies.withQuantities;

They should be present at runtime.
A lot of features depend on those libraries. For example to translate matrices from numpy into LaTex.
