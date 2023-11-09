From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 09 Nov 2023 02:30:38 +0000
Message-ID: <225513.rc1387412737@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1387398969@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1387398969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1387412737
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

No, I didn't try a different precedence for the `$ORIGIN` paths. It seemed to me that if some library is vendored alongside the given artifact, there's probably a reason for it--the artifact expects to be linked against that version, and this is more likely to succeed than if we link against whatever version is in Nixpkgs. I agree that this feels strange if the artifact should choose to vendor something like `glibc`, but in principle I think even that is something we should allow Julia's artifacts system to do if it wants.
