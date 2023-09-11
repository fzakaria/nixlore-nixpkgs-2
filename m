From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 11 Sep 2023 18:22:01 +0000
Message-ID: <248547.rc1321912086@nixpkgs.nixlore.dev>
In-Reply-To: <248547.rc1293342733@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.rc1293342733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1321912086
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/ld-fallback.patch b/pkgs/development/libraries/glibc/ld-fallback.patch
> @@ -0,0 +1,275 @@
> [...]
> +@@ -2160,6 +2203,17 @@ _dl_map_object (struct link_map *loader, const char *name,
> + 	}
> + #endif
> +
> ++      /* Try the LD_FALLBACK_PATH environment variable.  */
> ++      /* Made by copying LD_LIBRARY_PATH snippet above followed by
> ++          %s/env_path_list/fallback_path_list/g
> ++          %s/LA_SER_LIBPATH/LA_SER_DEFAULT/g

Hi! I'm pondering at the thought that maybe this PR (and generally, some kind of glibc patching) could improve the situation around `import torch` in a FHS (Ubuntu) environment, where PyTorch is built from nixpkgs with ROCm/CUDA support. At the very least, it could make tools like `numtide/nix-gl-host` "safer" by making it more explicit that the override should only affect a selection of libraries, but none of the libraries linked by Nix through the Runpaths.

And I'm re-iterating, but `makeWrapper` does not (reasonably) address `import torch`
