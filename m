From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: backport 9p-darwin to v6.2.0
Date: Thu, 03 Mar 2022 14:51:37 +0000
Message-ID: <162243.rc818732882@nixpkgs.nixlore.dev>
In-Reply-To: <162243.rc818696011@nixpkgs.nixlore.dev>
References: <162243@nixpkgs.nixlore.dev> <162243.rc818696011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162243#discussion_r818732882
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -113,6 +128,13 @@ stdenv.mkDerivation rec {
> [...]
>        --replace 'has_statx = cc.links(statx_test)' 'has_statx = false'
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    # Can likely be removed when updating derivation to 7.0
> +    # Seems similar to https://github.com/containers/podman/issues/8016#issuecomment-1044945831
> +    # If issue remains with 7.0, may need to be fixed upstream, or derivation may need other fix
> +    # to stop setting CONFIG_LINUX.
> +    sed -i "/fs_ss.add(when: 'CONFIG_LINUX', if_true: files('9p-util-linux.c'))/d" \
> +        hw/9pfs/meson.build

I wouldn't worry about it too much.  Fix it if you want, but it's fine this way as a temporary measure. :)
