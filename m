From: "jcpetruzza" <jcpetruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakoune: rework plugin support
Date: Sun, 01 Nov 2020 14:37:49 +0000
Message-ID: <91792.rc515630028@nixpkgs.nixlore.dev>
In-Reply-To: <91792.rc515527010@nixpkgs.nixlore.dev>
References: <91792@nixpkgs.nixlore.dev> <91792.rc515527010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91792#discussion_r515630028
X-GitHub-Login: jcpetruzza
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

Makes sense, changed this
