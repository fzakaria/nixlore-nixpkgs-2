From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmidi: add support for darwin
Date: Tue, 10 Aug 2021 08:39:35 +0000
Message-ID: <133328.rc685814374@nixpkgs.nixlore.dev>
In-Reply-To: <133328.patch.f29b9da698b7@nixpkgs.nixlore.dev>
References: <133328@nixpkgs.nixlore.dev> <133328.patch.f29b9da698b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133328#discussion_r685814374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portmidi/default.nix b/pkgs/development/libraries/portmidi/default.nix
> @@ -20,14 +20,30 @@ stdenv.mkDerivation rec {
> [...]
> +    "-framework CoreServices"
>    ];
>  
>    # XXX: This is to deactivate Java support.
>    patches = lib.singleton (fetchurl {
>      url = "https://raw.github.com/Rogentos/argent-gentoo/master/media-libs/"
>          + "portmidi/files/portmidi-217-cmake-libdir-java-opts.patch";
>      sha256 = "1jbjwan61iqq9fqfpq2a4fd30k3clg7a6j0gfgsw87r8c76kqf6h";

```suggestion
  patches = [ 
    (fetchurl {
      url = "https://raw.github.com/Rogentos/argent-gentoo/master/media-libs/portmidi/files/portmidi-217-cmake-libdir-java-opts.patch";
      sha256 = "1jbjwan61iqq9fqfpq2a4fd30k3clg7a6j0gfgsw87r8c76kqf6h";
```
