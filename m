From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pymanopt: fix build
Date: Mon, 15 Aug 2022 01:15:52 +0000
Message-ID: <184208.rc945372470@nixpkgs.nixlore.dev>
In-Reply-To: <184208.patch.1142380b3f20@nixpkgs.nixlore.dev>
References: <184208@nixpkgs.nixlore.dev> <184208.patch.1142380b3f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184208#discussion_r945372470
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
> @@ -18,12 +21,18 @@ buildPythonPackage rec {
> [...]
> +    # FIXME: Some numpy regression?
> +    # Traceback (most recent call last):
> +    #   File "/build/source/tests/manifolds/test_hyperbolic.py", line 270, in test_second_order_function_approximation
> +    #     self.run_hessian_approximation_test()
> +    #   File "/build/source/tests/manifolds/_manifold_tests.py", line 29, in run_hessian_approximation_test
> +    #     assert np.allclose(np.linalg.norm(error), 0) or (2.95 <= slope <= 3.05)
> +    # AssertionError
> +    rm tests/manifolds/test_hyperbolic.py

Can you add the missing `runHook`s to the phase?
