From: "PetarKirov" <PetarKirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Dlang update
Date: Mon, 08 Mar 2021 11:02:54 +0000
Message-ID: <115265.r606179513@nixpkgs.nixlore.dev>
In-Reply-To: <115265@nixpkgs.nixlore.dev>
References: <115265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115265#pullrequestreview-606179513
X-GitHub-Login: PetarKirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, nice work!

As recommend before, in the future we should allow all packages that depend on D to be work with all D compilers by taking a `dcompiler` parameter, or something like that.
The convention for many D projects follow is that the environment variable `$DMD` points to DMD-CLI-compatible D compiler (so `dmd`, `ldmd2` or `gdmd`) and `$DC` points to the actual D compiler (`dmd`, `ldc2`, `gdc`). Some build systems (Dub, I assume Meson as well) can work with the `$DC` directly, while others expect `$DMD` (for example most upstream D components - dmd, druntime, phobos, tools, etc.).
So perhaps, having package accept either `dmd` or `dc` in their attribute set, could be a better option than `dcompiler`, which is kind of ambiguous. Perhaps `dmd-like` (instead of `dmd`) if we want to be extra clear.

For example, it's highly desirable to build the `dmd` package with `ldc`, and for that, you would need to set `$HOST_DMD` to `${ldc}/bin/ldmd2`.

P.S. I see that the `dc` package name is not taken, so we could set it to point to `ldc` as the current D compiler.

Reviewed-by: PetarKirov <PetarKirov@users.noreply.github.com>
