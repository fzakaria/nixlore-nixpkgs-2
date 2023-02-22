From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.radian: init at 0.6.4 and provide radianWrapper
Date: Wed, 22 Feb 2023 07:19:42 +0000
Message-ID: <217517.rc1113921557@nixpkgs.nixlore.dev>
In-Reply-To: <217517.rc1113798641@nixpkgs.nixlore.dev>
References: <217517@nixpkgs.nixlore.dev> <217517.rc1113798641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217517#discussion_r1113921557
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    cffi
> +    six
> +  ] ++ (with rPackages; [
> +    reticulate
> +  ]);
> +
> +  nativeCheckInputs = [
> +    pytest

The libraries need to be there because they're called during the tests. This is how `rpy2` also handles this situation. They can be put in `buildInputs` as well (as is done by `rpy2`), but putting them in `nativeCheckInputs` doesn't work. I'm not sure if hardcoding them would help either.

I've tried using `rWrapper` and it doesn't work either.
