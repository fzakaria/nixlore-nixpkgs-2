From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: Overhaul for structured settings
Date: Fri, 06 Jan 2023 19:34:33 +0000
Message-ID: <208299.rc1063725444@nixpkgs.nixlore.dev>
In-Reply-To: <208299.rc1063475020@nixpkgs.nixlore.dev>
References: <208299@nixpkgs.nixlore.dev> <208299.rc1063475020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208299#discussion_r1063725444
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -100,42 +191,22 @@ let
> [...]
> -          type = types.lines;
> -          default = ''
> -            $plugins['authad'] = 0;
> -            $plugins['authldap'] = 0;
> -            $plugins['authmysql'] = 0;
> -            $plugins['authpgsql'] = 0;
> -          '';
> +          type = with types; oneOf [lines (attrsOf bool)];

Sounds good to me
