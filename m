From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Durus
Date: Wed, 27 Apr 2022 14:22:54 +0000
Message-ID: <170627.rc859865060@nixpkgs.nixlore.dev>
In-Reply-To: <170627.patch.89930b6786df@nixpkgs.nixlore.dev>
References: <170627@nixpkgs.nixlore.dev> <170627.patch.89930b6786df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170627#discussion_r859865060
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/durus/default.nix b/pkgs/development/python-modules/durus/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256:1kjiyfv5cb36g563bawj9hx563r3shhmcq77flkqb93b80qvkbqv";
> +  };
> +
> +  nativeBuildInputs = [ ];
> +  buildInputs = [  ];
> +
> +  doCheck = false;

Why are you not executing the test suite? If it's not possible in the Nix build sandbox or unfeasible, please add a comment noting why.

Test suites are relatively important for python packages as they are virtually the only sanity checking possible with it lacking type checking etc.

If you can't enable tests, add an `pythonImportsCheck` at least.
