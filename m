From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Wed, 12 Oct 2022 08:42:35 +0000
Message-ID: <188970.rc993165416@nixpkgs.nixlore.dev>
In-Reply-To: <188970.rc992696107@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.rc992696107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r993165416
X-GitHub-Login: sheepforce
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

Meh, that is uncool. Probably half of the test suite could have stochastic failures. This is somehow how molecular dynamics works. I have a hard time figuring out which of them are expected to stochastically fail, though. Let's hope this was the last one.
