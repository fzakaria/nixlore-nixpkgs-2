From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: widen cross support using emulation
Date: Tue, 18 Apr 2023 23:35:56 +0000
Message-ID: <226922.rc1170665330@nixpkgs.nixlore.dev>
In-Reply-To: <226922.patch.7cb210ff6b3a@nixpkgs.nixlore.dev>
References: <226922@nixpkgs.nixlore.dev> <226922.patch.7cb210ff6b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226922#discussion_r1170665330
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqmi/default.nix b/pkgs/development/libraries/libqmi/default.nix
> @@ -42,35 +43,45 @@ stdenv.mkDerivation rec {
> [...]
> -    (lib.mesonBool "gtk_doc" (stdenv.buildPlatform == stdenv.hostPlatform))
> -    (lib.mesonBool "introspection" (stdenv.buildPlatform == stdenv.hostPlatform))
> -    (lib.mesonBool "man" (stdenv.buildPlatform == stdenv.hostPlatform))
> +    (lib.mesonBool "gtk_doc" withIntrospection)
> +    (lib.mesonBool "introspection" withIntrospection)
> +    (lib.mesonBool "man" withMan)
> +    (lib.mesonBool "qrtr" withIntrospection)
> +    (lib.mesonBool "udev" withIntrospection)

i was able to build this with `withIntrospection = false` but `qrtr=true` and `udev=true`, and the resulting binaries launch and link to `libqrtr-glib.so`/`libgudev.so`.

is there a reason these are made conditional on introspection? i admittedly do not know much about libqmi.
