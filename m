From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 18:52:16 +0000
Message-ID: <209325.rc1069869297@nixpkgs.nixlore.dev>
In-Reply-To: <209325.rc1069385783@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.rc1069385783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069869297
X-GitHub-Login: AndersonTorres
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

Being redundant, my primary concern here is to make the code compile without `with`.

After this, it will be easy to prefix lib.

OTOH I don't believe this is bad code. It is similar to other programming languages like C++ namespaces and Python lib imports.
