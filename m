From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Mon, 24 Apr 2023 13:28:55 +0000
Message-ID: <217536.rc1175285975@nixpkgs.nixlore.dev>
In-Reply-To: <217536.rc1155051941@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.rc1155051941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1175285975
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

Yeah, moving this assertion to runtime does not add any value since caddy already [fails](https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1114564412) without this assertion.
