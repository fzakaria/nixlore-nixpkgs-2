From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwm: add conf option
Date: Wed, 29 Jul 2020 08:10:57 +0000
Message-ID: <94115.rc462117988@nixpkgs.nixlore.dev>
In-Reply-To: <94115.rc462112754@nixpkgs.nixlore.dev>
References: <94115@nixpkgs.nixlore.dev> <94115.rc462112754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94115#discussion_r462117988
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwm/default.nix b/pkgs/applications/window-managers/dwm/default.nix
> @@ -18,6 +20,10 @@ stdenv.mkDerivation {
>    # Allow users set their own list of patches
>    inherit patches;
>  
> +  # Allow users to set the config.def.h file containing the configuration
> +  postPatch = let configFile = if isDerivation conf || builtins.isPath conf then conf else writeText "config.def.h" conf;
> +  in optionalString (conf!=null) "cp ${configFile} config.def.h";
> +
>    buildPhase = " make ";

I'm not sure, if not should it be removed in this same PR? (I'm quite new to this)
