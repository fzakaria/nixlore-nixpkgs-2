From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.18.2 -> 0.19.3
Date: Thu, 04 Mar 2021 13:07:23 +0000
Message-ID: <115025.rc587454603@nixpkgs.nixlore.dev>
In-Reply-To: <115025.patch.c4bca174ff71@nixpkgs.nixlore.dev>
References: <115025@nixpkgs.nixlore.dev> <115025.patch.c4bca174ff71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115025#discussion_r587454603
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -32,35 +44,48 @@ let
> [...]
> +        { tree-sitter-typescript = grammars'.tree-sitter-typescript // { location = "typescript"; }; } //
> +        { tree-sitter-tsx = grammars'.tree-sitter-typescript // { location = "tsx"; }; };
> +    in
> +    lib.mapAttrs change grammars;
> +
> +  allGrammars =
> +    let
> +      ext = if stdenv.targetPlatform.isMacOS then ".dylib" else ".so";

you can use `stdenv.hostPlatform.extensions.sharedLibrary` isnteaad
