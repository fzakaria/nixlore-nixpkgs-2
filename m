From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixops: unbreak
Date: Wed, 10 Mar 2021 18:18:41 +0000
Message-ID: <115779.rc591760550@nixpkgs.nixlore.dev>
In-Reply-To: <115779.rc591586529@nixpkgs.nixlore.dev>
References: <115779@nixpkgs.nixlore.dev> <115779.rc591586529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115779#discussion_r591760550
X-GitHub-Login: jonringer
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

probably a PEP420 related issue, where only one of the ruamel packages can be imported.
