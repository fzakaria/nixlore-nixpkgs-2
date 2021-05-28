From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Fri, 28 May 2021 07:21:22 +0000
Message-ID: <123323.rc641326689@nixpkgs.nixlore.dev>
In-Reply-To: <123323.patch.b564cfbd9b0c@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev> <123323.patch.b564cfbd9b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#discussion_r641326689
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -121,4 +121,37 @@ let
> [...]
> +        ];
> +      }
> +    ) {};
> +    pythonWithRequests = requests.pythonModule.withPackages (ps: [ requests ]);
> +    in
> +    {
> +      condaExamplePackage = runCommand "import-requests" {} ''
> +        ${pythonWithRequests}/bin/python -c "import requests" > $out

`pythonWithRequests.interpreter` so it could also work with PyPy.
