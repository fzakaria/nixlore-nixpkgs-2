From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpm-tools: Specify dependencies and wrap executables
Date: Sun, 12 Jul 2020 02:03:00 +0000
Message-ID: <92966.rc453255922@nixpkgs.nixlore.dev>
In-Reply-To: <92966.patch.ad0ed4e4d028@nixpkgs.nixlore.dev>
References: <92966@nixpkgs.nixlore.dev> <92966.patch.ad0ed4e4d028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92966#discussion_r453255922
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/bpm-tools/default.nix b/pkgs/tools/audio/bpm-tools/default.nix
> @@ -12,14 +22,22 @@ stdenv.mkDerivation rec {
> [...]
>      patchShebangs bpm-graph
>    '';
>  
> -  installFlags = [
> -    "PREFIX=${placeholder "out"}"
> -  ];
> +  installPhase = ''
> +    install -D bpm $out/bin/bpm

Why not let it install like before and do the wrapping in `postFixup`? This way when a new program is added to the project, we will not forget to install it.
