From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/shells-pkgs: added environment.shellPkgs option
Date: Thu, 18 Nov 2021 12:15:59 +0000
Message-ID: <110762.rc752184763@nixpkgs.nixlore.dev>
In-Reply-To: <110762.patch.eb60f5c65dff@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev> <110762.patch.eb60f5c65dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762#discussion_r752184763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
> @@ -16,15 +15,25 @@ buildGoModule rec {
> [...]
> +      "${bash}/bin/bash";
>  
>    # replace the build phase to use the GNUMakefile instead
>    buildPhase = ''
>      make BASH_PATH=$BASH_PATH
>    '';
>  
> +  outputs = [ "out" ] ++ map (sh: "${sh}_interactiveShellInit");

Why do we have once the shells at the end and here at the front? Not very consistent.
