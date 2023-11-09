From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 09 Nov 2023 00:56:49 +0000
Message-ID: <225513.rc1387358692@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1387050568@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1387050568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1387358692
X-GitHub-Login: thomasjm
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

Hmm, I think that looking at `DT_NEEDED` is unnecessary, because we already know what dependencies are needed from Julia's dependency graph.

It took me a while to get this `patchelf` surgery right, so I'm not too inclined to change it unless a case is found where it doesn't work, but `autoPatchelfHook` does. I do like the aspect where it will fail if for some reason a dependency isn't resolved correctly by the approach above. Maybe we can punt on this?
