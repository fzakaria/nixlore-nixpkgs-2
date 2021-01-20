From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.pytest-order: init at 0.9.4
Date: Wed, 20 Jan 2021 15:45:23 +0000
Message-ID: <110141.rc561067402@nixpkgs.nixlore.dev>
In-Reply-To: <110141.patch.843b30d38ac7@nixpkgs.nixlore.dev>
References: <110141@nixpkgs.nixlore.dev> <110141.patch.843b30d38ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110141#discussion_r561067402
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-order/default.nix b/pkgs/development/python-modules/pytest-order/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "1mfw2x8r5hn4g5cd6jca92lvqrd9297gsc5bvz18dzjlrm8zlycc";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pytest
> +    pytest-xdist
> +    pytest-dependency
> +    pytest-mock

Only `pytest` should be in `propagatedBuildInputs`: https://github.com/mrbean-bremen/pytest-order/blob/v0.9.3/setup.py#L30
The rest should be put into `checkInputs`.
