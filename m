From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.numpy: fix failing tests and clang 16
Date: Wed, 19 Jul 2023 13:25:17 +0000
Message-ID: <244250.rc1268072268@nixpkgs.nixlore.dev>
In-Reply-To: <244250.rc1267755157@nixpkgs.nixlore.dev>
References: <244250@nixpkgs.nixlore.dev> <244250.rc1267755157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244250#discussion_r1268072268
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -54,6 +56,23 @@ in buildPythonPackage rec {
> [...]
> +  ] ++ lib.optionals (lib.versionOlder version "1.25") [
> +    # Backport from 1.25. `platform.machine` returns `arm64` on aarch64-darwin, which causes
> +    # differing results between `_selected_real_kind_func` and Fortran’s `selected_real_kind`.
> +    (fetchpatch {
> +      url = "https://github.com/numpy/numpy/commit/afcedf4b63f4a94187e6995c2adea0da3bb18e83.patch";
> +      hash = "sha256-cxBoimX5a9wC2qUIGAo5o/M2E9+eV63bV2/wLmfDYKg=";
> +    })
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [

I can move the conditional to the Python-side, but it seems like the test should be run on platforms where it is expected to work. The patch itself just uses `pytest.mark.skipif` to skip the complex256 test on x86_64-darwin.
