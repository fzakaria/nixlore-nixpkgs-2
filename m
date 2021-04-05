From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] libGL: use headers from glvnd
Date: Mon, 05 Apr 2021 14:05:28 +0000
Message-ID: <118479.rc607106239@nixpkgs.nixlore.dev>
In-Reply-To: <118479.patch.4bff6d04e44c@nixpkgs.nixlore.dev>
References: <118479@nixpkgs.nixlore.dev> <118479.patch.4bff6d04e44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118479#discussion_r607106239
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/stubs.nix b/pkgs/development/libraries/mesa/stubs.nix
> @@ -61,9 +61,9 @@ stdenv.mkDerivation {
>        cat <<EOF >$dev/lib/pkgconfig/$name.pc
>      Name: $name
>      Description: $lib library
> -    Version: ${mesa.version}
> +    Version: ${libglvnd.version}
>      Libs: -L${libglvnd.out}/lib -l$lib
> -    Cflags: -I${mesa.dev}/include -I${libglvnd.dev}/include
> +    Cflags: -I${libglvnd.dev}/include

This is the other part that's difficult to review. I haven't diffed `mesa.dev` and `libglvnd.dev` (yet) but if `mesa.dev` provides additional (or even just slightly different headers, e.g. due to older versions - wich seems very likely) this could potentially cause a lot of breakages (and due to the version change alone). Is there any official documentation for this and do we know what other distros do?
