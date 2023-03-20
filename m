From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-init: 0.1.1 -> 0.2.0
Date: Mon, 20 Mar 2023 13:39:57 +0000
Message-ID: <222105.rc1142137912@nixpkgs.nixlore.dev>
In-Reply-To: <222105.patch.f129d39c779f@nixpkgs.nixlore.dev>
References: <222105@nixpkgs.nixlore.dev> <222105.patch.f129d39c779f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222105#discussion_r1142137912
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-init/default.nix b/pkgs/tools/nix/nix-init/default.nix
> @@ -1,43 +1,79 @@
> [...]
>  , nix
>  , nurl
> -, callPackage
> -, spdx-license-list-data
>  }:
>  
> +let
> +  get-nix-license = callPackage ./get-nix-license.nix { };

depending on `callPackage` is discouraged now I think, it would be great if you pass the explicit dependencies or if you expose it somewhere in the toplevel (brr?) and pass it through the toplevel callPackage.
