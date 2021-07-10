From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rhythmbox daap support
Date: Sat, 10 Jul 2021 15:33:05 +0000
Message-ID: <129819.rc667353012@nixpkgs.nixlore.dev>
In-Reply-To: <129819.rc667344310@nixpkgs.nixlore.dev>
References: <129819@nixpkgs.nixlore.dev> <129819.rc667344310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129819#discussion_r667353012
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rhythmbox/default.nix b/pkgs/applications/audio/rhythmbox/default.nix
> @@ -33,6 +34,8 @@ in stdenv.mkDerivation rec {
>      wrapGAppsHook
>    ];
>  
> +  propagatedBuildInputs = [ libdmapsharing ];

`propagatedBuildInputs` do not do that. They only make it so that if you add `rhythmbox` to `buildInputs` of some other package, it would be as if you added `libdmapsharing` to its `buildInputs` as well.

Here you simply want a C program to be linked against a C library (I assume) so `buildInputs` should be sufficient. The compiler/linker will ensure that the library path is stored in the `DT_RUNPATH` entry of the resulting ELF file – no need to deal with any environments.
