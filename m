From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq: 8.17.1 -> 8.18.0
Date: Mon, 18 Sep 2023 18:09:11 +0000
Message-ID: <255303.rc1329107507@nixpkgs.nixlore.dev>
In-Reply-To: <255303.patch.90d8bd7fb843@nixpkgs.nixlore.dev>
References: <255303@nixpkgs.nixlore.dev> <255303.patch.90d8bd7fb843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255303#discussion_r1329107507
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/itauto/default.nix b/pkgs/development/coq-modules/itauto/default.nix
> @@ -33,4 +35,7 @@
>  }).overrideAttrs (o: lib.optionalAttrs
>    (o.version == "dev" || lib.versionAtLeast o.version "8.16") {
>      propagatedBuildInputs = [ coq.ocamlPackages.findlib ];
> +} // lib.optionalAttrs
> +  (o.version == "dev" || lib.versionAtLeast o.version "8.18") {
> +    nativeBuildInputs = with coq.ocamlPackages; [ ocaml findlib dune_3 ];

Why not use `useDuneifVersion`?
