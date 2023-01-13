From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:38:11 +0000
Message-ID: <209325.rc1069385783@nixpkgs.nixlore.dev>
In-Reply-To: <209325.r1247568821@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.r1247568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069385783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/gkraken.nix b/nixos/modules/hardware/gkraken.nix
> @@ -3,16 +3,17 @@
>  with lib;
>  
>  let
> +  inherit (lib)
> +    mdDoc mkEnableOption mkIf;

Each of those functions is used once. The file is not even 20 lines long. Both the inherit and with should be dropped and the three occurrences of lib should just be written out.
