From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.levenshtein: fix 0.18.1 build
Date: Thu, 14 Apr 2022 05:31:10 +0000
Message-ID: <168547.rc850095632@nixpkgs.nixlore.dev>
In-Reply-To: <168547.patch.a5bc2ea42966@nixpkgs.nixlore.dev>
References: <168547@nixpkgs.nixlore.dev> <168547.patch.a5bc2ea42966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168547#discussion_r850095632
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidfuzz-capi/default.nix b/pkgs/development/python-modules/rapidfuzz-capi/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "maxbachmann";
> +    repo = "rapidfuzz_capi";
> +    rev = "v.${version}";
> +    sha256 = "127mwjbyp2nfj846bxb3aajmhsgzfx4wfvizpnwb30yv2fcrpy7l";
> +  };
> +
> +  pythonImportsCheck = [ "rapidfuzz_capi" ];

This also needs `pytestCheckHook` in `checkInputs` or a `checkPhase`.
