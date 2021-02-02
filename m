From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry2nix: 1.14.0 -> 1.15.2
Date: Tue, 02 Feb 2021 13:31:12 +0000
Message-ID: <111649.rc568601872@nixpkgs.nixlore.dev>
In-Reply-To: <111649.patch.e0961cb5f361@nixpkgs.nixlore.dev>
References: <111649@nixpkgs.nixlore.dev> <111649.patch.e0961cb5f361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111649#discussion_r568601872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides.nix
> @@ -127,11 +127,23 @@ self: super:
> [...]
> +      substituteInPlace setup.py --replace "setuptools==" "setuptools>="
> +    '';
> +    buildInputs = old.buildInputs ++ [ self.setuptools ];
> +  });
> +
> +  ddtrace = super.ddtrace.overridePythonAttrs (old: {
> +    buildInputs = old.buildInputs ++
> +      (pkgs.lib.optionals pkgs.stdenv.isDarwin [ pkgs.darwin.IOKit ]) ++ [ self.cython ];

```suggestion
      (lib.optionals stdenv.isDarwin [ pkgs.darwin.apple_sdk.frameworks.IOKit ]) ++ [ self.cython ];
```
