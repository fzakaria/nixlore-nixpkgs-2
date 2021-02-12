From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maturin: replace name by pname
Date: Fri, 12 Feb 2021 17:39:54 +0000
Message-ID: <112775.c778338947@nixpkgs.nixlore.dev>
In-Reply-To: <112775@nixpkgs.nixlore.dev>
References: <112775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112775#issuecomment-778338947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112775` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

18 packages marked as broken and skipped:

- python37Packages.fastapi
- python37Packages.fastdiff
- python37Packages.graphene
- python37Packages.snapshottest
- python37Packages.starlette
- python37Packages.tumpa
- python38Packages.fastapi
- python38Packages.fastdiff
- python38Packages.graphene
- python38Packages.snapshottest
- python38Packages.starlette
- python38Packages.tumpa
- python39Packages.fastapi
- python39Packages.fastdiff
- python39Packages.graphene
- python39Packages.snapshottest
- python39Packages.starlette
- python39Packages.tumpa

  8 packages failed to build and are new build failures:

- python37Packages.qiskit: log was empty
- python37Packages.qiskit-aer: log was empty
- python37Packages.qiskit-aqua: log was empty
- python37Packages.qiskit-ignis: log was empty
- python38Packages.qiskit: log was empty
- python38Packages.qiskit-aer: log was empty
- python38Packages.qiskit-aqua: log was empty
- python38Packages.qiskit-ignis: log was empty

12 packages built:

- maturin
- python37Packages.johnnycanencrypt
- python37Packages.qiskit-ibmq-provider
- python37Packages.qiskit-terra
- python37Packages.retworkx
- python38Packages.johnnycanencrypt
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-terra
- python38Packages.retworkx
- python39Packages.johnnycanencrypt
- python39Packages.retworkx
- qutebrowser

some sandbox issue:
```
builder for '/nix/store/cx4rks4ldj0hp6yppk6dxpirs86m32qy-python3.7-scikit-learn-0.24.1.drv' failed with exit code 139; last 10 log lines:                                                       File "/nix/store/iggdm3cw03g0i92lfx848zvwsfn07hf0-python3.7-pytest-6.1.2/lib/python3.7/site-packages/_pytest/main.py", line 257 in wrap_session                                             File "/nix/store/iggdm3cw03g0i92lfx848zvwsfn07hf0-python3.7-pytest-6.1.2/lib/python3.7/site-packages/_pytest/main.py", line 306 in pytest_cmdline_main                                      File "/nix/store/1q5g02ampmn9mcj7lm9s9fdshnjh036i-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187 in _multicall                                            File "/nix/store/1q5g02ampmn9mcj7lm9s9fdshnjh036i-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87 in <lambda>                                               File "/nix/store/1q5g02ampmn9mcj7lm9s9fdshnjh036i-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93 in _hookexec                                              File "/nix/store/1q5g02ampmn9mcj7lm9s9fdshnjh036i-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286 in __call__                                                File "/nix/store/iggdm3cw03g0i92lfx848zvwsfn07hf0-python3.7-pytest-6.1.2/lib/python3.7/site-packages/_pytest/config/__init__.py", line 165 in main                                          File "/nix/store/iggdm3cw03g0i92lfx848zvwsfn07hf0-python3.7-pytest-6.1.2/lib/python3.7/site-packages/_pytest/config/__init__.py", line 187 in console_main                                  File "/nix/store/iggdm3cw03g0i92lfx848zvwsfn07hf0-python3.7-pytest-6.1.2/bin/.pytest-wrapped", line 9 in <module>                                                                         /nix/store/nxnzafl96xx78qz905p5jp6irc9ck942-stdenv-darwin/setup: line 1317: 70908 Segmentation fault: 11  HOME=$TMPDIR OMP_NUM_THREADS=1 pytest -k "not test_feature_importance_regression" --pyargs sklearn
```
