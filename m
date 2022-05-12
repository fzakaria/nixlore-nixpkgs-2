From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix -qt build
Date: Thu, 12 May 2022 12:32:10 +0000
Message-ID: <172451.rc871321618@nixpkgs.nixlore.dev>
In-Reply-To: <172451.patch.451135d15e7e@nixpkgs.nixlore.dev>
References: <172451@nixpkgs.nixlore.dev> <172451.patch.451135d15e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172451#discussion_r871321618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -1,29 +1,125 @@
> [...]
>  assert builtins.elem variant [ "fresh" "still" ];
>  
>  let
> +  inherit (lib)
> +    flatten flip
> +    concatMapStrings concatMapStringsSep concatStringsSep
> +    getDev getLib
> +    optional optionals optionalString;

Please revert this. Maintaining this list instead of writing ``lib.`` is not an improvement.
