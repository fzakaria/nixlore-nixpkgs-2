From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awesome: add wrapped awesome to systemPackages
Date: Fri, 03 Sep 2021 07:45:45 +0000
Message-ID: <95750.rc701673391@nixpkgs.nixlore.dev>
In-Reply-To: <95750.patch.a05a815e0722@nixpkgs.nixlore.dev>
References: <95750@nixpkgs.nixlore.dev> <95750.patch.a05a815e0722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95750#discussion_r701673391
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/awesome.nix b/nixos/modules/services/x11/window-managers/awesome.nix
> @@ -11,6 +11,15 @@ let
>      " --search " + (getLuaPath path "share") +
>      " --search " + (getLuaPath path "lib")
>    );
> +  awesomeWrapped = pkgs.buildEnv { 
> +    name = "awesome-wrapper"; 
> +    paths = [ (writeScriptBin "awesome" ''
> +      exec ${awesome}/bin/awesome ${lib.optionalString cfg.noArgb "--no-argb"} ${makeSearchPath cfg.luaModules} "$@"
> +    '')

You are missing a semicolon here therefore eval fails.
