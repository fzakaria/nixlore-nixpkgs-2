From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Mon, 17 Apr 2023 12:30:33 +0000
Message-ID: <226218.rc1168613101@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1168613101
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -62,20 +139,15 @@ stdenv.mkDerivation rec {
> [...]
> -  ] ++ lib.optionals (!stdenv.isDarwin) [
> -    "--with-x=yes"
> -    "--with-gui=xlib,fb"
> -    "--enable-m17nlib" #character encodings
> -  ] ++ lib.optionals stdenv.isDarwin [
> -    "--with-gui=quartz"
> +    "--with-imagelib=${imagelibChoice}"
> +    "--with-type-engines=${lib.concatStringsSep "," (builtins.attrNames (lib.filterAttrs (n: v: v) typeEnginesChoices))}"

Nit: That's function took a bit to understand and you're using it three times. Extracting it into a var with a descriptive name would be nice.
