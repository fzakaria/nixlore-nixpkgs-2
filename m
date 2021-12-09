From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Thu, 09 Dec 2021 08:11:28 +0000
Message-ID: <149731.rc765523046@nixpkgs.nixlore.dev>
In-Reply-To: <149731.rc765326623@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.rc765326623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765523046
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf-py.sh b/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
> @@ -0,0 +1,91 @@
> [...]
> +# behaviour as fixupOutputHooks because the setup hook for patchelf is run in
> +# fixupOutput and the postFixup hook runs later.
> +
> +# The following could work (disabling patchelf rpath compression makes sense,
> +# as we overwrite it ourselves for all the binaries).
> +# BUT, changing phases breaks tools that rely on having a properly functioning
> +# install after the fixupPhase.
> +export dontPatchELF=1

It is not needed, but it is a sensible default as running the patchelfHook makes little sense. autoPatchelfHook is a strict superset of features.
