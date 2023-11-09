From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 09 Nov 2023 02:05:30 +0000
Message-ID: <225513.rc1387398969@nixpkgs.nixlore.dev>
In-Reply-To: <225513.patch.36bf6afd42e7@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.patch.36bf6afd42e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1387398969
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/python/extract_artifacts.py b/pkgs/development/julia-modules/python/extract_artifacts.py
> @@ -0,0 +1,99 @@
> [...]
> +      other_libs = extra_libs.get(uuid, [])
> +
> +      fixup = f"""fixupPhase = let
> +          libs = lib.concatMap (lib.mapAttrsToList (k: v: v.path))
> +                               [{" ".join(["uuid-" + x for x in depends_on])}];
> +          in ''
> +            find $out -type f -executable -exec \
> +              patchelf --set-rpath \$ORIGIN:\$ORIGIN/../lib:${{lib.makeLibraryPath (["$out" glibc] ++ libs ++ (with pkgs; [{" ".join(other_libs)}]))}} {{}} \;

Did you find it necessary for `$ORIGIN` and `$ORIGIN/../lib` to have take precedence over nixpkgs' glibc and libs? This, in particular, means that any vendored libraries potentially distributed with the package would be loaded first, even when there's one we've built from source
