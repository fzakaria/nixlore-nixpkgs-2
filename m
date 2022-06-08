From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luarocks: 3.8.0 -> 3.9.0
Date: Wed, 08 Jun 2022 05:52:18 +0000
Message-ID: <176375.rc891945103@nixpkgs.nixlore.dev>
In-Reply-To: <176375.patch.75a0709f6733@nixpkgs.nixlore.dev>
References: <176375@nixpkgs.nixlore.dev> <176375.patch.75a0709f6733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176375#discussion_r891945103
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -332,15 +332,23 @@ with prev;
> [...]
>  
> -      buildInputs = [ pkgs.libuv ];
> +      # to make sure we dont use bundled deps
> +      postUnpack = ''
> +        rm -rf deps/lua deps/libuv
> +      '';
> +
> +      buildInputs = [ pkgs.libuv final.lua ];

Why is `final.lua` all of sudden needed?
