From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tsfresh: init at 0.17.0
Date: Wed, 25 Aug 2021 11:34:11 +0000
Message-ID: <102455.rc695664389@nixpkgs.nixlore.dev>
In-Reply-To: <102455.patch.93d2cd629b98@nixpkgs.nixlore.dev>
References: <102455@nixpkgs.nixlore.dev> <102455.patch.93d2cd629b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102455#discussion_r695664389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  # Tries to access the network
> +  pytestFlagsArray = [
> +    "tests/"
> +    "--ignore=tests/integrations"
> +  ] ++  lib.optionals stdenv.isDarwin [
> +      "--ignore=tests/units/utilities/test_distribution.py"
> +  ];

Please use the new pytestCheckHook flags.
