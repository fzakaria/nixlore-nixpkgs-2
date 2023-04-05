From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.csexp: 1.5.1 -> 1.5.2
Date: Wed, 05 Apr 2023 07:40:33 +0000
Message-ID: <223084.rc1158138565@nixpkgs.nixlore.dev>
In-Reply-To: <223084.patch.8d0242209333@nixpkgs.nixlore.dev>
References: <223084@nixpkgs.nixlore.dev> <223084.patch.8d0242209333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223084#discussion_r1158138565
X-GitHub-Login: ulrikstrid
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

I think we should just hold off on merging this until we can move it to dune 3 instead. Unless @vbgl is of another opinion.
