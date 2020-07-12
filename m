From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpm-tools: Specify dependencies and wrap executables
Date: Sun, 12 Jul 2020 02:08:09 +0000
Message-ID: <92966.rc453256285@nixpkgs.nixlore.dev>
In-Reply-To: <92966.patch.ad0ed4e4d028@nixpkgs.nixlore.dev>
References: <92966@nixpkgs.nixlore.dev> <92966.patch.ad0ed4e4d028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92966#discussion_r453256285
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/bpm-tools/default.nix b/pkgs/tools/audio/bpm-tools/default.nix
> @@ -12,14 +22,22 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  nativeBuildInputs = [ makeWrapper ];
> +
>    patchPhase = ''
>      patchShebangs bpm-tag
>      patchShebangs bpm-graph
>    '';

This should be removed. All installed executables will have shebangs patched automatically, and this also breaks `patches` attribute.
