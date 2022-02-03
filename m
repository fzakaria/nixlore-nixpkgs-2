From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geometric: init at 0.9.7.2
Date: Thu, 03 Feb 2022 09:31:06 +0000
Message-ID: <157841.rc798372523@nixpkgs.nixlore.dev>
In-Reply-To: <157841.rc797699337@nixpkgs.nixlore.dev>
References: <157841@nixpkgs.nixlore.dev> <157841.rc797699337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157841#discussion_r798372523
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geometric/default.nix b/pkgs/development/python-modules/geometric/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    networkx
> +    numpy
> +    scipy
> +    six
> +    pytest-cov
> +  ];
> +
> +  checkInputs = [

Yup, just tried it myself. `pytest` and `pytest-cov` simply don't execute any tests (`0 tests ran in 0.000s`) as it seems not to discover them, while `pytestCheckHook` runs them and fails due to missing .xyz files and interfaces.
