From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sun, 16 Apr 2023 13:37:55 +0000
Message-ID: <226218.rc1167926545@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1167371372@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1167371372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167926545
X-GitHub-Login: doronbehar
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

> I suggest inline this, using `lib.elem x list`

That was I missing, thanks!
