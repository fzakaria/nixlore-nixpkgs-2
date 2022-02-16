From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discourse: 2.9.0.beta1 -> 2.9.0.beta2
Date: Wed, 16 Feb 2022 00:59:56 +0000
Message-ID: <160242.rc807445497@nixpkgs.nixlore.dev>
In-Reply-To: <160242.patch.6c58dd3afdda@nixpkgs.nixlore.dev>
References: <160242@nixpkgs.nixlore.dev> <160242.patch.6c58dd3afdda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160242#discussion_r807445497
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

@talyz It looks like Discourse has started using the ember CLI tools to build some of the assets for production. They still have an option to turn it off, but probably we should figure out how to get the default working here. I've tried a couple of things without success so far, so if you have suggestions, that would be helpful!
