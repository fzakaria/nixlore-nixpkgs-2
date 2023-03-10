From: "blurgyy" <blurgyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.backendStdenv: mismatch with stdenv causes libstdc++ errors
Date: Fri, 10 Mar 2023 16:26:30 +0000
Message-ID: <220341.c1464055391@nixpkgs.nixlore.dev>
In-Reply-To: <220341@nixpkgs.nixlore.dev>
References: <220341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220341#issuecomment-1464055391
X-GitHub-Login: blurgyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered similar issues while trying to use `jax` and `optax` at 1e383aada51b416c6c27d4884d2e258df201bc11.  With `cudaSupport` enabled, `jax` fails 6 tests at `pytestCheckPhase` and can be worked around via setting `doCheck = false;` in `overridePythonAttrs`, while `optax` fails at `pythonImportsCheckPhase`, overriding with `pythonImportsCheck = []` makes the build succeed but cannot import in the built environment (expected since it did not pass the `pythonImportsCheckPhase`).
