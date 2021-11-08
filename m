From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Mon, 08 Nov 2021 09:55:23 +0000
Message-ID: <144253.rc744563218@nixpkgs.nixlore.dev>
In-Reply-To: <144253.rc743236626@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.rc743236626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r744563218
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cppe/default.nix b/pkgs/development/python-modules/cppe/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  # The python interface requires eigen3, but builds from a checkout in tree.
> +  # Using the nixpkgs version instead.
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace '"external/eigen3",' '"${eigen}/include/eigen3",'
> +  '';
> +
> +  nativeBuildInputs = [ cmake pytestCheckHook ];

Not entirely sure what you mean. Do you mean putting `pytest` in `checkInput`? This one does not work with `disabledTestPaths` then.
