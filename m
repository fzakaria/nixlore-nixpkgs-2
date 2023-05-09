From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botamusique: move to fetchNpmDeps
Date: Tue, 09 May 2023 00:00:44 +0000
Message-ID: <230092.rc1187996535@nixpkgs.nixlore.dev>
In-Reply-To: <230092.rc1186722499@nixpkgs.nixlore.dev>
References: <230092@nixpkgs.nixlore.dev> <230092.rc1186722499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230092#discussion_r1187996535
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/botamusique/default.nix b/pkgs/tools/audio/botamusique/default.nix
> @@ -59,17 +53,28 @@ stdenv.mkDerivation rec {
>      ./no-runtime-update.patch
>    ];
>  
> +  prePatch = ''
> +    postPatchHooks=("''${postPatchHooks[@]/npmConfigHook}")
> +  '';

I think we could probably add an `npmRoot` kinda like `cargoRoot`. Would you like for me to work on that @winterqt?
