From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moto: 1.3.14 -> 1.3.16
Date: Sun, 14 Feb 2021 20:14:39 +0000
Message-ID: <107838.rc575858562@nixpkgs.nixlore.dev>
In-Reply-To: <107838.rc575858454@nixpkgs.nixlore.dev>
References: <107838@nixpkgs.nixlore.dev> <107838.rc575858454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107838#discussion_r575858562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
> @@ -72,26 +78,180 @@ buildPythonPackage rec {
> [...]
> -              -e test_invoke_async_function \
> -              -e test_passthrough_requests
> -  '';
> +  pytestFlagsArray = [
> +    # Multiple test files still import boto, like
> +    # https://github.com/spulec/moto/blob/63ce647123755e4c4693a89f52c254596004c098/tests/test_autoscaling/test_autoscaling.py#L2
> +    # This causes them to get skipped during collection
> +    "--ignore=tests/test_awslambda/test_policy.py"

Just suggested that, too.
