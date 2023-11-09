From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 09 Nov 2023 09:20:11 +0000
Message-ID: <225513.rc1387708888@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1387398969@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1387398969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1387708888
X-GitHub-Login: thomasjm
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

> we reuse patches applied elsewhere in the package set

Potentially at the expense of losing any patches the Julia ecosystem has applied. But yeah, I agree this is worth trying. It might even be the key to getting CUDA to work :)
