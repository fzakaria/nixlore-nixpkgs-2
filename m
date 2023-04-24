From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Mon, 24 Apr 2023 13:18:07 +0000
Message-ID: <217536.rc1175271817@nixpkgs.nixlore.dev>
In-Reply-To: <217536.rc1155051941@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.rc1155051941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1175271817
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -41,6 +41,14 @@ let
>      in
>        "${if pkgs.stdenv.buildPlatform == pkgs.stdenv.hostPlatform then Caddyfile-formatted else Caddyfile}/Caddyfile";
>  
> +  adminDisabled = lib.fileContents (pkgs.runCommand "caddy-config-adapted" {} ''

That whole check has been added following the review and conversation in https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1136776641

If we move this to `ExecStartPre`, we might as well just remove it entirely again.
The whole point of that check was being able to assert it at eval time.

I personally don't see all that much value in keeping it :thinking:
