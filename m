From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Fri, 10 Dec 2021 05:14:34 +0000
Message-ID: <149731.rc766343269@nixpkgs.nixlore.dev>
In-Reply-To: <149731.rc765326623@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.rc765326623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r766343269
X-GitHub-Login: aszlig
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

If it's not needed, I would not set it because even if we leave aside the scenario where you want to set `dontAutoPatchelf` and use `autoPatchelf` manually, it also will cause surprising/confusing behaviour if you do eg. `stdenv.mkDerivation { ...; dontPatchelf = false; }`.
