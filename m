From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins: create scope and add some plugins
Date: Thu, 31 Dec 2020 19:38:23 +0000
Message-ID: <107834.rc550679493@nixpkgs.nixlore.dev>
In-Reply-To: <107834.rc550612519@nixpkgs.nixlore.dev>
References: <107834@nixpkgs.nixlore.dev> <107834.rc550612519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107834#discussion_r550679493
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fish-plugins/build-fish-plugin.nix b/pkgs/misc/fish-plugins/build-fish-plugin.nix
> @@ -0,0 +1,77 @@
> [...]
> +  rtpPath = "share/fish";
> +
> +  mapToFuncPath = v:
> +    if lib.isString v
> +    then v
> +    else "${v}/${rtpPath}/vendor_functions.d";
> +
> +  fishWithFunctionPath = plugins: let

Good idea, this would be useful.

I think it can be done by creating some `wrapFish` package which would accept lists of plugins, custom functions, completion scripts, initialisation scripts and environment variables as customisation parameters.

This is a bit involved though and I'd prefer to keep that for a separate pull request.
