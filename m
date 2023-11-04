From: "slenderq" <slenderq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Sat, 04 Nov 2023 22:52:32 +0000
Message-ID: <149812.c1793573650@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-1793573650
X-GitHub-Login: slenderq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed this issue with Qt application by applying this hack to NixOS configuration:
> 
> ```nix
> { pkgs, lib, ...  }:
> let
>   missing-gsettings-schemas-fix = builtins.readFile "${pkgs.stdenv.mkDerivation {
>     name = "missing-gsettings-schemas-fix";
>     dontUnpack = true; # Make it buildable without “src” attribute
>     buildInputs = [ pkgs.gtk3 ];
>     installPhase = '' printf %s "$GSETTINGS_SCHEMAS_PATH" > "$out" '';
>   }}";
> in
> {
>   # Fix for “No GSettings schemas are installed on the system” error
>   # that causes Qt application to crash when opening file picker dialog window.
>   environment.sessionVariables.XDG_DATA_DIRS = lib.mkAfter [ "${missing-gsettings-schemas-fix}" ];
> }
> ```

This fixed the "GSettings schema" errors that I was in getting in the sooperlooper package. 
It seems this affects a bunch of different packages?
