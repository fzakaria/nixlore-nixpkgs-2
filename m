From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discourse: 2.9.0.beta1 -> 2.9.0.beta2
Date: Thu, 17 Feb 2022 15:46:33 +0000
Message-ID: <160242.rc809194560@nixpkgs.nixlore.dev>
In-Reply-To: <160242.rc807445497@nixpkgs.nixlore.dev>
References: <160242@nixpkgs.nixlore.dev> <160242.rc807445497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160242#discussion_r809194560
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
> @@ -166,8 +166,13 @@ let
> [...]
>        nodePackages.uglify-js
>        nodePackages.terser
> +      oxipng
>      ];
>  
> +    # Without this set we get this error message:
> +    # > Error running ember build
> +    EMBER_CLI_PROD_ASSETS = 0;

It looks like getting this to work may involve packaging a bunch of yarn applications that live at https://github.com/discourse/discourse/tree/main/app/assets/javascripts
