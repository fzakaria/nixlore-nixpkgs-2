From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haxe: add 4.1 and 4.0 compiler versions
Date: Wed, 14 Apr 2021 13:45:42 +0000
Message-ID: <118112.rc613260981@nixpkgs.nixlore.dev>
In-Reply-To: <118112.patch.cfc59981c4ee@nixpkgs.nixlore.dev>
References: <118112@nixpkgs.nixlore.dev> <118112.patch.cfc59981c4ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118112#discussion_r613260981
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
> @@ -1,9 +1,23 @@
> [...]
> +    (self: super: {
> +      # haxe 4.0 and 4.1 unfortunately need an older version of extlib
> +      ocaml_extlib-1-7-7 = super.ocaml_extlib.overrideAttrs (_: rec {
> +        version = "1.7.7";
> +        src = fetchurl {
> +          url = "https://github.com/ygrek/ocaml-extlib/releases/download/${version}/extlib-${version}.tar.gz";
> +          sha256 = "1sxmzc1mx3kg62j8kbk0dxkx8mkf1rn70h542cjzrziflznap0s1";
> +        };

You could reuse `fetchFromGitHub` here.
