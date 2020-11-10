From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.6.0 -> 6.8.0
Date: Tue, 10 Nov 2020 17:30:51 +0000
Message-ID: <103309.rc520742762@nixpkgs.nixlore.dev>
In-Reply-To: <103309.rc520739680@nixpkgs.nixlore.dev>
References: <103309@nixpkgs.nixlore.dev> <103309.rc520739680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103309#discussion_r520742762
X-GitHub-Login: jtojnar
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

Yeah, this is not possible with Meson/`ninja`. You will need to patch it here https://gitlab.com/libvirt/libvirt/-/blob/v6.7.0/meson.build#L1818-1827.
