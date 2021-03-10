From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixops: unbreak
Date: Wed, 10 Mar 2021 14:50:34 +0000
Message-ID: <115779.rc591586529@nixpkgs.nixlore.dev>
In-Reply-To: <115779.patch.dc7fd28f2a34@nixpkgs.nixlore.dev>
References: <115779@nixpkgs.nixlore.dev> <115779.patch.dc7fd28f2a34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115779#discussion_r591586529
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dateparser/0.x.nix b/pkgs/development/python-modules/dateparser/0.x.nix
> @@ -0,0 +1,55 @@
> [...]
> +    parameterized
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [ "tests" ];
> +
> +  disabledTestPaths = [
> +    "tests/test_dateparser_data_integrity.py" # ImportError: No module named ruamel.yaml

@jonringer Can you explain this? Maybe it's related to https://github.com/NixOS/nixpkgs/commit/a4fc8c4b938f7ec88d6f2ecee3338bf8b5c351bc.
