From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: add support for -native-compiler yes
Date: Thu, 06 Apr 2023 16:27:07 +0000
Message-ID: <224110.rc1160019215@nixpkgs.nixlore.dev>
In-Reply-To: <224110.patch.555faa05d4ac@nixpkgs.nixlore.dev>
References: <224110@nixpkgs.nixlore.dev> <224110.patch.555faa05d4ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224110#discussion_r1160019215
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -152,7 +154,9 @@ self = stdenv.mkDerivation {
>         else [ ocamlPackages.lablgtk ])
>    ;
>  
> -  propagatedBuildInputs = ocamlPropagatedBuildInputs;
> +  propagatedBuildInputs =
> +    ocamlPropagatedBuildInputs
> +    ++ optional native-compiler [ ocamlPackages.ocaml ];

This could probably be added directly inside `ocamlPropagatedBuildInputs`...
