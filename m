From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:47:09 +0000
Message-ID: <209325.rc1069397682@nixpkgs.nixlore.dev>
In-Reply-To: <209325.r1247568821@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.r1247568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069397682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/n8n.nix b/nixos/tests/n8n.nix
> @@ -1,13 +1,13 @@
> [...]
>    port = 5678;
>  in
>  {
>    name = "n8n";
> -  meta.maintainers = with maintainers; [ freezeboy k900 ];
> +  meta.maintainers = builtins.attrValues {
> +    inherit (lib.maintainers) freezeboy k900;
> +  };

IMO this code is now actually worse and not understandable for a beginner. I am against changing multi maintainer entries to use a function instead of being a list which uses with very locally.
