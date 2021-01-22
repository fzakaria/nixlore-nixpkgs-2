From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] pythonPackages.virtualenv: 20.2.1 -> 20.3.1
Date: Fri, 22 Jan 2021 18:22:08 +0000
Message-ID: <110474.rc562823061@nixpkgs.nixlore.dev>
In-Reply-To: <110474.rc562620375@nixpkgs.nixlore.dev>
References: <110474@nixpkgs.nixlore.dev> <110474.rc562620375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110474#discussion_r562823061
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
> @@ -47,10 +54,34 @@ buildPythonPackage rec {
> [...]
> +
> +  preCheck = "export HOME=$(mktemp -d)";
> +
> +  # Ignore tests which requires network access
> +  pytestFlagsArray = [
> +    "--ignore tests/unit/create/test_creator.py"
> +    "--ignore tests/unit/seed/embed/test_bootstrap_link_via_app_data.py"
> +  ];

It does not work and there is no mention of it in `pkgs/development/interpreters/python/hooks/pytest-check-hook.sh`.
