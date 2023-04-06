From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages_12.cudatoolkit: hotfix after switching to autoPatchelfHook
Date: Thu, 06 Apr 2023 19:10:41 +0000
Message-ID: <224986.rc1160161276@nixpkgs.nixlore.dev>
In-Reply-To: <224986.rc1160155304@nixpkgs.nixlore.dev>
References: <224986@nixpkgs.nixlore.dev> <224986.rc1160155304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224986#discussion_r1160161276
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -205,6 +221,13 @@ backendStdenv.mkDerivation rec {
> [...]
>      ''}
> +      ${lib.optionalString (lib.versionAtLeast version "11.8")
> +      # error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/.......-cudatoolkit-12.0.1/host-linux-x64/Plugins/imageformats/libqtiff.so
> +      # we only ship libtiff.so.6, so let's use qt plugins built by Nix.
> +      # TODO: don't copy, come up with a symlink-based "merge"
> +    ''
> +      rsync ${lib.getLib qt6Packages.qtimageformats}/lib/qt-6/plugins/ $out/host-linux-x64/Plugins/ -aP
> +    ''}

> how does using Qt plugins built by nix

...because Nix builds Qt plugins against nixpkgs' libtiff and they end up linking to `.so.6`

> Also, why use rsync instead of simply ln -s? Ideally we'd like to avoid copying files b/w outputs.

No good reason at all, other than I wanted a "synchronize these two directory trees recursively" operation, and rsync is one. Either way, we want to be _removing_ all of these plugins, and for all versions of cuda, so we'll have rewritten this patch before we can close https://github.com/NixOS/nixpkgs/issues/224646
