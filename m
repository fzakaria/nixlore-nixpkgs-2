From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 09 Nov 2023 02:53:41 +0000
Message-ID: <225513.rc1387425153@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1387398969@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1387398969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1387425153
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

> there's probably a reason for it-

They might just assume they won't be able to find it on the host...


Not a blocker, but I would suggest to consider giving nixpkgs the priority. This should be somewhat safe, assuming versioned sonames: e.g. if a package depends on `libcublas.so.11` and vendors a copy, and we happen to give it `libcublas.so.12`, the linker would just skip our version and fall back to one from `$ORIGIN` (in fact, the autopatchelf hook would strip libcublas.so.12 from the runpath as unneeded, so it won't even be part of the runtime closure unless it's really used). On the other hand, using packages from nixpkgs has the mentioned benefit that we rely on prebuilt stuff less and that we reuse patches applied elsewhere in the package set...
