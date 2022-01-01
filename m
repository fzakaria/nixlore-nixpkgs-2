From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chex: init at unstable-2021-12-16
Date: Sat, 01 Jan 2022 12:05:42 +0000
Message-ID: <152969.rc777104961@nixpkgs.nixlore.dev>
In-Reply-To: <152969.rc777058835@nixpkgs.nixlore.dev>
References: <152969@nixpkgs.nixlore.dev> <152969.rc777058835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152969#discussion_r777104961
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    jaxlib
> +  ];
> +
> +  # Flaky tests with ~25% flakiness caused by `set_n_cpu_devices` usage and error messages
> +  # `RuntimeError: Attempted to set 1 devices, but 6 CPUs already available: ensure that `set_n_cpu_devices` is executed before any JAX operation.`

I couldn't reproduce it outside of nix env. Also when running via `pytest` (= after adding `pytestCheckHook`) I cannot reproduce it inside nix env either (ran multiple tens of builds without an issue). Given upstream uses `pytest` themselves when running the tests - it's unlikely they'll accept a bug report about `setup.py test` execution. Added `pytestCheckHook` into the derivation and removed tests exclusions.
