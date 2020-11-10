From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.6.0 -> 6.8.0
Date: Tue, 10 Nov 2020 17:19:35 +0000
Message-ID: <103309.rc520734944@nixpkgs.nixlore.dev>
In-Reply-To: <103309.rc520686334@nixpkgs.nixlore.dev>
References: <103309@nixpkgs.nixlore.dev> <103309.rc520686334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103309#discussion_r520734944
X-GitHub-Login: teto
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

but then I had the feeling that some "auto" were enabled despite missing libraries. Might have been a misunderstanding from my part or a poor meson config (thjat's their first iteration). They have lots of option so maybe it's sensible to disable by default and enable only what we need ?
