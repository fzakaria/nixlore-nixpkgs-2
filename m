From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Fri, 16 Jun 2023 08:42:26 +0000
Message-ID: <227145.c1594333776@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1594333776
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Summary of broken builds
As of the [latest `nixpkgs-review` run](https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1594234344), this list is exhaustive.

## Python 3.10
- `numpyro` gets broken by this PR.
  ```
  /nix/store/xcza13s5nd61w4wbncngh8x6l7p6gnhq-pytest-check-hook/nix-support/setup-hook: line 53:   297 Aborted (core dumped) /nix/store/6qk2ybm2yx2dxmx9h4dikr1shjhhbpfr-python3-3.10.11/bin/python3.10 -m pytest -k "not test_beta_binomial_log_prob and not test_collapse_beta and not test_cpu and not test_gamma_poisson and not test_gof and not test_hpdi and not test_kl_dirichlet_dirichlet and not test_kl_univariate and not test_mean_var and not data_load and not test_jsb_chorales and not test_zero_inflated_logits_probs_agree and not test_model_transformation"
  ```
  Affected packages (which build thus fails):
  - `arviz`
  - `bambi`
  - `pymc`

- `tensorflow-datasets` gets broken by this PR.
  Tests fails (`maximum crashed workers reached: 192`).
  Affected packages (which build thus fails):
  - `dm-sonnet`

- `scikit-tda` is broken on `master` as well. It is not related to this PR (`kmapper` is broken).

## Python 3.11
- `jmp` is broken on `master` as well. It is not related to this PR.
  Affected packages (which build thus fails):
  - `dm-haiku`
