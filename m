From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: validate config at build time
Date: Sat, 24 Dec 2022 16:52:40 +0000
Message-ID: <205561.rc1056851248@nixpkgs.nixlore.dev>
In-Reply-To: <205561.patch.a768871934dd@nixpkgs.nixlore.dev>
References: <205561@nixpkgs.nixlore.dev> <205561.patch.a768871934dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205561#discussion_r1056851248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -489,6 +521,15 @@ in
>          '';
>        };
>  
> +      validateConfig = mkOption {
> +        default = pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform;

This should be ``pkgs.stdenv.buildPlatform.canExecute stdenv.hostPlatform``
