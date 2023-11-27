From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 2.1.65 -> 2.1.66 + refactor
Date: Mon, 27 Nov 2023 07:31:44 +0000
Message-ID: <252981.rc1405741770@nixpkgs.nixlore.dev>
In-Reply-To: <252981.patch.5ccdb37a8b1f@nixpkgs.nixlore.dev>
References: <252981@nixpkgs.nixlore.dev> <252981.patch.5ccdb37a8b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252981#discussion_r1405741770
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -118,35 +119,37 @@ let
> [...]
>  in
>  python3.pkgs.buildPythonApplication {
> -  inherit pname version src;
> +  inherit pname version;
> +
> +  outputs = [ "doc" "man" "out" ];
>  
> -  outputs = [ "out" "doc" "man" ];

Thank you for this refactor btw :) but Why did the order of outputs change here? By not having "out" first, it means that `nix-build -A anki` links the `doc` output as `result` rather than the `out` one
