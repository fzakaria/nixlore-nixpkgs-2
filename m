From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:47:47 +0000
Message-ID: <209325.rc1069398505@nixpkgs.nixlore.dev>
In-Reply-To: <209325.r1247568821@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.r1247568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069398505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
> @@ -27,9 +26,7 @@ let
>    bobProjectId = "3";
>  in {
>    name = "gitlab";
> -  meta = with pkgs.lib.maintainers; {
> -    maintainers = [ globin yayayayaka ];
> -  };
> +  meta.maintainers = with lib.maintainers; [ globin yayayayaka ];

I would have done the same
