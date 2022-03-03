From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: backport 9p-darwin to v6.2.0
Date: Thu, 03 Mar 2022 14:23:35 +0000
Message-ID: <162243.rc818705048@nixpkgs.nixlore.dev>
In-Reply-To: <162243.rc818696011@nixpkgs.nixlore.dev>
References: <162243@nixpkgs.nixlore.dev> <162243.rc818696011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162243#discussion_r818705048
X-GitHub-Login: willcohen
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

I don't like it either, but it's definitely temporary. If preferred, since this PR it's become a little [clearer](https://github.com/containers/podman/issues/13256#issuecomment-1054563197) that it's quite likely just an issue with the backport patch itself and the renamed file. I'm only 90% sure it would work, but I might try splitting the commit into two pieces (first rename, then add the comment) so it applies better. Homebrew is having the same issue. If that doesn't resolve it, I might still leave this in. I probably won't get to this until the weekend.
