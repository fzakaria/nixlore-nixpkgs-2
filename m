From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove sri hashes
Date: Mon, 01 Jun 2020 16:32:27 +0000
Message-ID: <89308.rc433350082@nixpkgs.nixlore.dev>
In-Reply-To: <89308.patch.8d705d9f116a@nixpkgs.nixlore.dev>
References: <89308@nixpkgs.nixlore.dev> <89308.patch.8d705d9f116a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89308#discussion_r433350082
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix b/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix
> @@ -146,7 +146,7 @@ let
>      else
>        pkgs.fetchurl {
>          url = predictURLFromPypi { inherit pname file hash kind; };
> -        inherit hash;
> +        sha256 = builtins.elemAt (builtins.match "sha256:(.*)" hash) 0; # nix 2.0 backwards compatibility.

If we go this route, poetry2nix should probably be updated to handle this properly.

/cc @adisbladis
