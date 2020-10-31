From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakoune: rework plugin support
Date: Sat, 31 Oct 2020 18:48:48 +0000
Message-ID: <91792.rc515527010@nixpkgs.nixlore.dev>
In-Reply-To: <91792.patch.464804b43f6e@nixpkgs.nixlore.dev>
References: <91792@nixpkgs.nixlore.dev> <91792.patch.464804b43f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91792#discussion_r515527010
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/wrapper.nix b/pkgs/applications/editors/kakoune/wrapper.nix
> @@ -1,44 +1,32 @@
> [...]
>  
>  let
> -  getPlugins = { plugins ? [] }: plugins;
> +  # prefer "plugins" over "configure.plugins", but both work
> +  requestedPlugins =
> +    if builtins.length plugins > 0
> +      then plugins
> +      else configure.plugins or [];

Why not just concatenate the two? This seems the lest surprising and simplest.
