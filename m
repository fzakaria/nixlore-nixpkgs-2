From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discourse: 2.9.0.beta1 -> 2.9.0.beta2
Date: Wed, 23 Mar 2022 18:14:45 +0000
Message-ID: <160242.rc833583447@nixpkgs.nixlore.dev>
In-Reply-To: <160242.rc807445497@nixpkgs.nixlore.dev>
References: <160242@nixpkgs.nixlore.dev> <160242.rc807445497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160242#discussion_r833583447
X-GitHub-Login: talyz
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

Sorry, I've been very busy with other stuff, but finally got some time to look into this. I have a draft solution here: https://github.com/NixOS/nixpkgs/pull/165481. Still need to make the update script update the yarn deps, but it's building and running fine for me. The fact that beta2 said beta1 was because they forgot to update the version number, so your build probably works as it should :)
