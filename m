From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.csexp: 1.5.1 -> 1.5.2
Date: Wed, 05 Apr 2023 08:05:59 +0000
Message-ID: <223084.rc1158166518@nixpkgs.nixlore.dev>
In-Reply-To: <223084.rc1158138565@nixpkgs.nixlore.dev>
References: <223084@nixpkgs.nixlore.dev> <223084.rc1158138565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223084#discussion_r1158166518
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/csexp/default.nix b/pkgs/development/ocaml-modules/csexp/default.nix
> @@ -1,24 +1,30 @@
> [...]
> -    sha256 = "sha256-1gXkBl+pCliABEDvLzOi2TE5i/LCIGGorLffhFwKrAI=";
> +    hash = "sha256-GhTdBLtDeaQZkCSFUGKMd5E6nAfzw1wTcLaWDml3h/8=";
>    };
>  
> -  minimumOCamlVersion = "4.03";
> -  useDune2 = true;
> +  postPatch = ''
> +    substituteInPlace dune-project --replace "dune 3.4" "dune 2.0"

I completely agree with you on this point, Ulrik.
