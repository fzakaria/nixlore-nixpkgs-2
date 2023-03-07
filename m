From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.scipy can't be build with other blasProvider than openBlas
Date: Tue, 07 Mar 2023 08:37:34 +0000
Message-ID: <206866.c1457764348@nixpkgs.nixlore.dev>
In-Reply-To: <206866@nixpkgs.nixlore.dev>
References: <206866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206866#issuecomment-1457764348
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scipy using Meson needs to be configured explicitly with a blas/lapack implementation. They've introduced the `-Dblas` and `-Dlapack` flags for that. Because we need a wheel we use the `meson-python` build backend, which invokes `meson`. This bypasses our setup hook so it is not possible to just set 
```
mesonFlags = ["-Dblas=${blas.implementation}" "-Dlapack=${lapack.implementation}"];
```
Instead, we need to pass these options to `pip` which then passes it to `meson-python`. As it is now, our `pip-build-hook.sh` does not support passing `--config-settings`. This needs to be added. Maybe just a `pipBuildFlags` analogous to our `pipInstallFlags`.

A more crude approach would be to patch `meson-python` to pick up our `mesonFlags`. Probably easiest though.
