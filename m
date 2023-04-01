From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Sat, 01 Apr 2023 03:55:30 +0000
Message-ID: <217536.rc1155051941@nixpkgs.nixlore.dev>
In-Reply-To: <217536.patch.27b7132e811a@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.patch.27b7132e811a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1155051941
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -41,6 +41,14 @@ let
>      in
>        "${if pkgs.stdenv.buildPlatform == pkgs.stdenv.hostPlatform then Caddyfile-formatted else Caddyfile}/Caddyfile";
>  
> +  adminDisabled = lib.fileContents (pkgs.runCommand "caddy-config-adapted" {} ''

I think checking if admin is disabled should be done in `ExecStartPre` because

1. `caddy adapt` runs without checking `pkgs.stdenv.buildPlatform == pkgs.stdenv.hostPlatform`, which is inconsistent with config formatting in this module and may cause issues (cc the author of the platform check @aanderse)
2. current implementation of `adminDisabled` introduces [IFD][ifd], which should be avoided if possible according to nixos wiki.

The disadvantage of my proposed change is that checking if admin is disabled is moved from eval time to run time.

[ifd]: https://nixos.wiki/wiki/Import_From_Derivation
