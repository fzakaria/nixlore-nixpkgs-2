From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages_12.cudatoolkit: hotfix after switching to autoPatchelfHook
Date: Thu, 06 Apr 2023 19:02:59 +0000
Message-ID: <224986.rc1160155304@nixpkgs.nixlore.dev>
In-Reply-To: <224986.patch.b100b0a1cc11@nixpkgs.nixlore.dev>
References: <224986@nixpkgs.nixlore.dev> <224986.patch.b100b0a1cc11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224986#discussion_r1160155304
X-GitHub-Login: samuela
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

I'm not sure I follow the logic of this comment... how does using Qt plugins built by nix alleviate the `.so.5` vs `.so.6` version issue?

Also, why use rsync instead of simply `ln -s`? Ideally we'd like to avoid copying files b/w outputs.
