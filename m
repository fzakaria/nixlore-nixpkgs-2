From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Sun, 27 Mar 2022 20:02:46 +0000
Message-ID: <164664.rc835955239@nixpkgs.nixlore.dev>
In-Reply-To: <164664.patch.5f11812069ee@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev> <164664.patch.5f11812069ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#discussion_r835955239
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/QuickChick/default.nix b/pkgs/development/coq-modules/QuickChick/default.nix
> @@ -30,8 +33,42 @@ mkCoqDerivation {
> [...]
> +      patchNative =
> +        lib.optionalString recent
> +          "substituteInPlace Makefile --replace quickChickTool.byte quickChickTool.native";
> +    in
> +      lib.concatStringsSep "\n" [ patchNative patchOcamlBuild ];
>  
>    mlPlugin = true;
>    extraNativeBuildInputs = lib.optional recent coq.ocamlPackages.ocamlbuild;

A simpler fix is to change this line to:
`extraNativeBuildInputs = lib.optionals recent [ coq.ocaml coq.ocamlPackages.ocamlbuild ];`
