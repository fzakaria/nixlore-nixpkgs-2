From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Sun, 27 Mar 2022 20:06:44 +0000
Message-ID: <164664.rc835955622@nixpkgs.nixlore.dev>
In-Reply-To: <164664.rc835955239@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev> <164664.rc835955239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#discussion_r835955622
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

Thanks for finding this and pinging me @vbgl :pray: I saw this on some OCaml package as well and think I got it fixed
