From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq: default to version 8.16
Date: Wed, 12 Oct 2022 18:38:36 +0000
Message-ID: <195516.rc993786153@nixpkgs.nixlore.dev>
In-Reply-To: <195516.rc992246471@nixpkgs.nixlore.dev>
References: <195516@nixpkgs.nixlore.dev> <195516.rc992246471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195516#discussion_r993786153
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -68,11 +70,12 @@ let
>    '' else "";
>    ocamlPackages = if !isNull customOCamlPackages then customOCamlPackages
>      else with versions; switch coq-version [
> -      { case = range "8.14" "8.14"; out = ocamlPackages_4_12; }
> +      { case = range "8.16" "8.17"; out = ocamlPackages_4_14; }
> +      { case = range "8.14" "8.15"; out = ocamlPackages_4_12; }
>        { case = range "8.11" "8.13"; out = ocamlPackages_4_10; }

Thanks for the feed-back. I guess such a change can wait a further PR.
