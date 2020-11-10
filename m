From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.6.0 -> 6.8.0
Date: Tue, 10 Nov 2020 16:13:01 +0000
Message-ID: <103309.rc520686334@nixpkgs.nixlore.dev>
In-Reply-To: <103309.patch.87a292adbd1c@nixpkgs.nixlore.dev>
References: <103309@nixpkgs.nixlore.dev> <103309.patch.87a292adbd1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103309#discussion_r520686334
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -66,45 +66,46 @@ in stdenv.mkDerivation rec {
> [...]
> +    # "CFLAGS=-I${libtirpc.dev}/include/tirpc"
> +    "-Dattr=enabled"
> +    "-Dapparmor=enabled"
> +    "-Dsecdriver_apparmor=enabled"
> +    "-Dnumad=enabled"
> +    "-Dmacvtap=enabled"
> +    "-Dvirtualport=enabled"
> +    "-Dstorage_disk=enabled"

We force all features defaulting to auto to enabled:

https://github.com/NixOS/nixpkgs/blob/fd950b9fc7bc97f38b5583bd08e3840834ea6712/pkgs/development/tools/build-managers/meson/setup-hook.sh#L15

so these are mostly redundant:

https://gitlab.com/libvirt/libvirt/-/blob/v6.7.0/meson_options.txt
