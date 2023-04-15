From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sat, 15 Apr 2023 08:42:49 +0000
Message-ID: <226218.rc1167441237@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1167371372@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1167371372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167441237
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -19,25 +87,44 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-gfs5cdwUUwSBWwJJSaxrQGWJvLkI27RMlk5QvDALEDg=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config autoconf wrapGAppsHook ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    autoconf
> +  ] ++ addIfHas "mlconfig" toolsChoices [

Discussion on a third alternative which you already implemented: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167433115
