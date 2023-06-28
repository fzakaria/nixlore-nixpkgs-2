From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Wed, 28 Jun 2023 06:52:21 +0000
Message-ID: <239969.rc1244766496@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1244725236@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1244725236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1244766496
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,46 +22,156 @@
> [...]
> +    ${python.pythonForBuild.interpreter} -m pip wheel \
> +      --verbose \
> +      --no-index \
> +      --no-deps \
> +      --no-clean \
> +      --no-build-isolation \
> +      --wheel-dir dist \
> +      --config-settings 'builddir=build' \

> this should be supported by adding a `pipBuildFlags` to `pip-build-hook.sh` similar as the `pipInstallFlags` for `pip-install-hook.sh`. All you need then is set that variable and `preBuild` without copying the build phase.

Sounds good! I can prepare a PR and mark this as a draft in the meantime.
