From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Sun, 04 Dec 2022 17:51:46 +0000
Message-ID: <203093.rc1039007538@nixpkgs.nixlore.dev>
In-Reply-To: <203093.patch.20172d624ead@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev> <203093.patch.20172d624ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#discussion_r1039007538
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylatex/default.nix b/pkgs/development/python-modules/pylatex/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-7JE8xKryf7sjvlUjDH7jUMm7CyirjPbmWo+reWeGIlc=";
> +  };
> +
> +  propagatedBuildInputs = [ ordered-set ] ++
> +    lib.optionals withMatplotlib [ matplotlib ] ++
> +    lib.optionals withMatrices [ numpy ] ++
> +    lib.optionals withQuantities [ numpy quantities ];

Please use `passthru.optional-dependencies` instead of flags.
