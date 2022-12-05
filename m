From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Mon, 05 Dec 2022 09:28:07 +0000
Message-ID: <203093.rc1039347630@nixpkgs.nixlore.dev>
In-Reply-To: <203093.rc1039007538@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev> <203093.rc1039007538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#discussion_r1039347630
X-GitHub-Login: MayNiklas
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

@fabaff I tried using `pytestCheckHook`.
But there are two problems with it:

1. we need LaTex to execute the tests -> a really big dependency taking up a lot of resources.
2. not all tests are currently passing (https://travis-ci.org/github/JelteF/PyLaTeX/builds).

To my understanding, adding tests would therefore break a otherwise working package.
What is your opinion on this?
