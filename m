From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add opentelemetry packages to python3Packages
Date: Tue, 30 May 2023 13:50:31 +0000
Message-ID: <227333.rc1210306947@nixpkgs.nixlore.dev>
In-Reply-To: <227333.rc1210160802@nixpkgs.nixlore.dev>
References: <227333@nixpkgs.nixlore.dev> <227333.rc1210160802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227333#discussion_r1210306947
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "opentelemetry" ];
> +
> +  doCheck = false;
> +
> +  # Enable tests via passthru to avoid cyclic dependency with opentelemetry-test-utils.
> +  passthru.tests.${pname} = pythonPackages.${pname}.overridePythonAttrs { doCheck = true; };

I don't think `buildPythonPackage` supports the `finalAttrs` fixed-point approach like `mkDerivation` does. I tried that first. I'll switch to `let`.
