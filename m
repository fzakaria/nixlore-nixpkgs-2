From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libguestfs: 1.40.2 -> 1.44.1
Date: Sat, 28 Aug 2021 08:18:01 +0000
Message-ID: <135900.rc697835078@nixpkgs.nixlore.dev>
In-Reply-To: <135900.rc697759037@nixpkgs.nixlore.dev>
References: <135900@nixpkgs.nixlore.dev> <135900.rc697759037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135900#discussion_r697835078
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
> @@ -12,19 +12,19 @@ assert javaSupport -> jdk != null;
> [...]
> -    url = "https://libguestfs.org/download/1.40-stable/${pname}-${version}.tar.gz";
> -    sha256 = "ad6562c48c38e922a314cb45a90996843d81045595c4917f66b02a6c2dfe8058";
> +    url = "https://libguestfs.org/download/1.44-stable/${pname}-${version}.tar.gz";
> +    sha256 = "09dhmlbfdwirlmkasa28x69vqs5xndq0lnng6b4if76s6bfxrdvj";
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook makeWrapper pkg-config ];
> +  nativeBuildInputs = [ autoreconfHook bison flex getopt makeWrapper pkg-config ];

I just enabled strictDeps and moved cdrkit, cpio, gperf, OCaml, Perl to nativeBuildInputs to make it build. I fear some other dependencies in `buildInputs` should go in `nativeBuildInputs`.
