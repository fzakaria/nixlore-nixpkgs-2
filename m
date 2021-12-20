From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: bash -> bashNonInteractive & bashInteractive -> bash
Date: Mon, 20 Dec 2021 17:02:04 +0000
Message-ID: <151227.rc772529541@nixpkgs.nixlore.dev>
In-Reply-To: <151227.patch.12a07bed16ee@nixpkgs.nixlore.dev>
References: <151227@nixpkgs.nixlore.dev> <151227.patch.12a07bed16ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151227#discussion_r772529541
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.1.nix b/pkgs/shells/bash/5.1.nix
> @@ -24,7 +24,7 @@ let
>    });
>  in
>  stdenv.mkDerivation rec {
> -  name = "bash-${optionalString interactive "interactive-"}${version}-p${toString (builtins.length upstreamPatches)}";
> +  name = "bash-${optionalString (!interactive) "Noninteractive-"}${version}-p${toString (builtins.length upstreamPatches)}";

Same. (lowercase?)
