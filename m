From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.6.0 -> 6.8.0
Date: Tue, 10 Nov 2020 17:28:55 +0000
Message-ID: <103309.rc520741404@nixpkgs.nixlore.dev>
In-Reply-To: <103309.rc520686334@nixpkgs.nixlore.dev>
References: <103309@nixpkgs.nixlore.dev> <103309.rc520686334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103309#discussion_r520741404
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

Yeah, I noticed the you are setting the `-Dauto_features=disabled` afterwards. Autotools behave as if `-Dauto_features=auto` was set so force-enabling every feature like we do with Meson must have been quite a shock. Setting `mesonAutoFeatures = "auto"` would be fine for now, though we generally prefer `enabled` since it will fail loudly when a new feature is added so we cannot miss it.
