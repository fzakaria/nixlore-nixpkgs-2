From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Thu, 09 Mar 2023 22:29:29 +0000
Message-ID: <218035.c1462916391@nixpkgs.nixlore.dev>
In-Reply-To: <218035@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#issuecomment-1462916391
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures:
```
error: builder for '/nix/store/9hrvr6cfrjcm41829sanav6r1y2p5fhv-python3.10-torchinfo-1.64.drv' failed with exit code 1;
       last 10 log lines:
       >                 "Failed to run torchinfo. See above stack traces for more details. "
       >                 f"Executed layers up to: {executed_layers}"
       >             ) from e
       > E           RuntimeError: Failed to run torchinfo. See above stack traces for more details. Executed layers up to: []
       >
       > torchinfo/torchinfo.py:303: RuntimeError
       > =========================== short test summary info ============================
       > FAILED tests/exceptions_test.py::test_input_size_half_precision - RuntimeError: Failed to run torchinfo. See above stack traces for more deta...
       > ============ 1 failed, 55 passed, 6 skipped, 2 deselected in 7.04s =============
       > /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/9hrvr6cfrjcm41829sanav6r1y2p5fhv-python3.10-torchinfo-1.64.drv'.
error: builder for '/nix/store/n06x3d9zs61a2m0cw1nmmxsd42n5n93l-python3.10-treex-0.6.11.drv' failed with exit code 1;
       last 10 log lines:
       >   /build/source/tests/nn/test_sequential.py:38: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
       >     leaves = jax.tree_leaves(mlp)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_treex.py::TestTreex::test_is_tree - assert False
       > FAILED tests/test_treex.py::TestTreex::test_list - AssertionError: assert False
       > FAILED tests/test_treex.py::TestTreex::test_treelist - assert False
       > ============ 3 failed, 147 passed, 101 warnings in 98.92s (0:01:38) ============
       > /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/n06x3d9zs61a2m0cw1nmmxsd42n5n93l-python3.10-treex-0.6.11.drv'.
error: 1 dependencies of derivation '/nix/store/gizrf302d6d0ips7ngigzk4wy6nmvrzi-python3.10-elegy-0.8.6.drv' failed to build
error: 2 dependencies of derivation '/nix/store/l9ljdzkw64025nwhjbc7382pinb4c5w3-review-shell.drv' failed to build
```
are not related.
