From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnatcoll-core: fix build on x86_64-darwin
Date: Tue, 09 May 2023 09:24:54 +0000
Message-ID: <230710.rc1188373576@nixpkgs.nixlore.dev>
In-Reply-To: <230710.patch.0acb5e2466b2@nixpkgs.nixlore.dev>
References: <230710@nixpkgs.nixlore.dev> <230710.patch.0acb5e2466b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230710#discussion_r1188373576
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gprbuild/gpr-project-path-hook.sh b/pkgs/development/tools/build-managers/gprbuild/gpr-project-path-hook.sh
> @@ -6,3 +6,16 @@ addAdaObjectsPath() {
> [...]
> +        install_name_tool -id $f $f || true
> +        for rpath in $(otool -L $f | grep rpath | awk '{print $1}'); do
> +            install_name_tool -change $rpath $out/lib/$(basename $rpath) $f || true
> +        done
> +    done
> +}
> +
> +if [ "$(uname)" = "Darwin" ]; then

This is incorrect. If cross compiling from darwin, it will incorrectly try to run this hook and if cross compiling to darwin (albeit that is not possible atm in a way that'd break) it'd incorrectly not run this hook.

Instead of stuffing this into `gpr-project-path-hook.sh`, I'd make this a *separate* setup hook and add it to `gprbuild` depending on `stdenv.targetPlatform`.
