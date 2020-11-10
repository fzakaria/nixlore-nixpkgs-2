From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.6.0 -> 6.8.0
Date: Tue, 10 Nov 2020 17:26:21 +0000
Message-ID: <103309.rc520739680@nixpkgs.nixlore.dev>
In-Reply-To: <103309.patch.87a292adbd1c@nixpkgs.nixlore.dev>
References: <103309@nixpkgs.nixlore.dev> <103309.patch.87a292adbd1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103309#discussion_r520739680
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -66,45 +66,46 @@ in stdenv.mkDerivation rec {
> [...]
> +    "-Dfuse=disabled" # todo check against previous config
> +    "-Dhal=disabled" # todo check against previous config
> +    "-Dglusterfs=disabled" # todo check against previous config
> +    (opt "storage_iscsi" enableIscsi)
> +    (opt "storage_zfs" (stdenv.isLinux && zfs != null))
>    ] ++ optionals stdenv.isLinux [
> -    "QEMU_BRIDGE_HELPER=/run/wrappers/bin/qemu-bridge-helper"
> -    "QEMU_PR_HELPER=/run/libvirt/nix-helpers/qemu-pr-helper"

@jtojnar any idea how to set those variables now ?  I've seen they still exist in the meson build but doesn't seem like we can set them, more like we'll have to susbstitute them afterwards
