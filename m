From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: bash -> bashNonInteractive & bashInteractive -> bash
Date: Mon, 20 Dec 2021 17:01:27 +0000
Message-ID: <151227.rc772529055@nixpkgs.nixlore.dev>
In-Reply-To: <151227.patch.dad0b294d3c9@nixpkgs.nixlore.dev>
References: <151227@nixpkgs.nixlore.dev> <151227.patch.dad0b294d3c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151227#discussion_r772529055
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/4.4.nix b/pkgs/shells/bash/4.4.nix
> @@ -25,7 +25,7 @@ let
>  in
>  
>  stdenv.mkDerivation rec {
> -  name = "bash-${optionalString interactive "interactive-"}${version}-p${toString (builtins.length upstreamPatches)}";
> +  name = "bash-${optionalString (!interactive) "Noninteractive-"}${version}-p${toString (builtins.length upstreamPatches)}";

Maybe lowercase? It was lowercase before.
```suggestion
  name = "bash-${optionalString (!interactive) "noninteractive-"}${version}-p${toString (builtins.length upstreamPatches)}";
```
