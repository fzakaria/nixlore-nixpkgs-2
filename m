From: "LinusDierheimer" <LinusDierheimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Fri, 17 Jun 2022 22:03:41 +0000
Message-ID: <176819.c1159261862@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1159261862
X-GitHub-Login: LinusDierheimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintainer of fastfetch here. I just stumbled across this merge request, and first of, thanks for considering fastfetch for your repository!

The way fastfetch works is that if it is compiled with support for a library, it uses `dlopen` / `dlsym` at runtime. According to the [linux man page](https://linux.die.net/man/3/dlopen), dlopen checks every directory listed in `LD_LIBRARY_PATH` before proceeding to the standard directories (`/usr/lib`, `/lib`, `/usr/lib64`, `/usr/local/lib`, ...).

If NixOS doesn't have its shared libraries in one of those standard directories, and `LD_LIBRARY_PATH` doesn't contain the right directory, i am happy to patch fastfetch to work anyway. Shouldn't be too hard, because i already [wrap dlopen](https://github.com/LinusDierheimer/fastfetch/blob/master/src/common/library.c), so i only would need to change it in one place.

About the compile flags, they should usually all be enabled. Compiling with support for `librpm.so` for example doesn't mean, that `librpm.so` has to be present at run or compile time (the headers must be at compile time tho), just that it will try to `dlopen` it at runtime. They are mainly there for Gentoo, where users compile their own packages, and decide the feature support at compile time (use flags). If packaged for a repository, it only makes sense to disable features that 100% will never be needed, e.g. `librpm.so` support for the arch linux package. Executable size is just barely impacted by it.

If you want to test it, `OpenGL` is one of the few modules that don't work without a library at all. Use `fastfetch --structure opengl --show-errors` to see if it works. You can also pass `--gl egl/glx/osmesa` to fast and simple switch between which library is loaded.

I don't really know how Nix works, but together i am sure we will make fastfetch work with it.
