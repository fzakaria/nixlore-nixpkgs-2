From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 09 Nov 2023 02:03:29 +0000
Message-ID: <225513.rc1387397743@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1387050568@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1387050568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1387397743
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/python/extract_artifacts.py b/pkgs/development/julia-modules/python/extract_artifacts.py
> @@ -0,0 +1,99 @@
> [...]
> +          libs = lib.concatMap (lib.mapAttrsToList (k: v: v.path))
> +                               [{" ".join(["uuid-" + x for x in depends_on])}];
> +          in ''
> +            find $out -type f -executable -exec \
> +              patchelf --set-rpath \$ORIGIN:\$ORIGIN/../lib:${{lib.makeLibraryPath (["$out" glibc] ++ libs ++ (with pkgs; [{" ".join(other_libs)}]))}} {{}} \;
> +            find $out -type f -executable -exec \
> +              patchelf --set-interpreter ${{glibc}}/lib/ld-linux-x86-64.so.2 {{}} \;
> +          ''"""

> we already know what dependencies are needed from Julia's dependency graph

We don't have to trust it though. The hook provides additional guarantees (which are still far from perfect)

> It took me a while to get this patchelf surgery right

Ooh... I imagine

> ...unless a case is found where it doesn't work, but autoPatchelfHook does

First guess: cross-"compilation". If the user instantiates nixpkgs as, e.g., `import nixpkgs { system = "x86_64-linux"; crossSystem = "aarch64-linux"; }`, the hook would also refuse to link an aarch64 binary to an x86_64 dependency. Although, I think, the `glibc` example above would still work
