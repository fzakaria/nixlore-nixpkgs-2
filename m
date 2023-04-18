From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Tue, 18 Apr 2023 10:47:58 +0000
Message-ID: <226218.rc1169849823@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1169849823
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,85 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> +let
> +  # Retarns a comma separated string list of all attributes that are true in
> +  # attribute set `attrset`. Useful for our configureFlags
> +  commaSepAttrs = attrset:
> +    lib.concatStringsSep "," (builtins.attrNames (lib.filterAttrs (n: v: v) attrset))
> +  ;

👍
