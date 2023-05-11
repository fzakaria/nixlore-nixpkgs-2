From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lmfit: init at 1.2.1
Date: Thu, 11 May 2023 06:15:50 +0000
Message-ID: <230865.rc1190681388@nixpkgs.nixlore.dev>
In-Reply-To: <230865.patch.ef9c36840a5f@nixpkgs.nixlore.dev>
References: <230865@nixpkgs.nixlore.dev> <230865.patch.ef9c36840a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230865#discussion_r1190681388
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lmfit/default.nix b/pkgs/development/python-modules/lmfit/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pytest-cov, pytestCheckHook, pandas, matplotlib,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "lmfit";
> +  version = "1.2.1";
> +
> +  format = "setuptools";

Slight preference towards pyproject build, as it is more future-proof.

Requires `setuptools` and `setuptools-scm` in `nativeBuildInputs`. Not `wheel`, putting it in there is cargo culting.
