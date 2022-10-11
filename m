From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Tue, 11 Oct 2022 19:18:12 +0000
Message-ID: <188970.rc992696107@nixpkgs.nixlore.dev>
In-Reply-To: <188970.patch.334f2a858424@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.patch.334f2a858424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r992696107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/openmm/default.nix b/pkgs/development/libraries/science/chemistry/openmm/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    hash = "sha256-2PYUGTMVQ5qVDeeABrwR45U3JIgo2xMXKlD6da7y3Dw=";
> +  };
> +
> +  # "This test is stochastic and may occassionally fail". It does.
> +  postPatch = ''
> +    rm \
> +      platforms/*/tests/Test*BrownianIntegrator.* \
> +      serialization/tests/TestSerializeIntegrator.cpp

and another one...
```
exception: Assertion failure at TestLangevinIntegrator.h:123.  Expected 9.97736, found 10.6743 (This test is stochastic and may occasionally fail)
```
