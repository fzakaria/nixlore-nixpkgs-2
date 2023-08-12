From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add pkgs.callOverlay function
Date: Sat, 12 Aug 2023 16:40:29 +0000
Message-ID: <180557.rc1292375789@nixpkgs.nixlore.dev>
In-Reply-To: <180557.rc1171177518@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev> <180557.rc1171177518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557#discussion_r1292375789
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
> @@ -7,5 +7,35 @@
> [...]
> +      callOverlay (final: prev: { a = 42; })
> +      => { a = 42 }
> +  */
> +  callOverlay = overlay:
> +    let
> +      newPkgs = overlay newPkgs pkgs // {
> +        pkgs = newPkgs;
> +        callPackage = pkgs.lib.callPackageWith newPkgs;

related? https://github.com/nixpkgs-architecture/issues/issues/21
