From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sun, 16 Apr 2023 14:32:17 +0000
Message-ID: <226218.rc1167955784@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1167437137@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1167437137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167955784
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -19,25 +87,44 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ addIfHas "mlconfig" toolsChoices [
> +    wrapGAppsHook
> +  ];
>    buildInputs = [
> -    libX11
> +    gtk
> +    vte
> +  ] ++ lib.optionals (imagelibChoice == "gdk-pixbuf") [

> Nit: If you use `optionals` that often, just inherit it from lib once and stop the `lib.` spam.

I don't mind this spam that much personally, I copy paste these lines anyway, and it will save me only 4 letters. Will do it if you insist.
