From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Mon, 07 Aug 2023 21:22:30 +0000
Message-ID: <203093.rc1286395039@nixpkgs.nixlore.dev>
In-Reply-To: <203093.patch.20172d624ead@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev> <203093.patch.20172d624ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#discussion_r1286395039
X-GitHub-Login: pbsds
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

Should these be part of the default runtime closure, or are they only needed at check time? If the latter, consider moving them to `checkInputs`
