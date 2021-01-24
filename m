From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] pythonPackages.virtualenv: 20.2.1 -> 20.3.1
Date: Sun, 24 Jan 2021 15:38:29 +0000
Message-ID: <110474.rc563309890@nixpkgs.nixlore.dev>
In-Reply-To: <110474.rc562620375@nixpkgs.nixlore.dev>
References: <110474@nixpkgs.nixlore.dev> <110474.rc562620375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110474#discussion_r563309890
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

It doesn't work. See https://github.com/NixOS/nixpkgs/pull/108529#issuecomment-766361674.
