From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mons: migrate to resholve.mkDerivation
Date: Sun, 22 May 2022 20:33:17 +0000
Message-ID: <174039.rc878922146@nixpkgs.nixlore.dev>
In-Reply-To: <174039.patch.56dd7b9b1c55@nixpkgs.nixlore.dev>
References: <174039@nixpkgs.nixlore.dev> <174039.patch.56dd7b9b1c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174039#discussion_r878922146
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mons/default.nix b/pkgs/tools/misc/mons/default.nix
> @@ -12,17 +22,46 @@ stdenv.mkDerivation rec {
> [...]
> -  '';
> +  solutions = {
> +    mons = {
> +      scripts = [
> +        "bin/mons"
> +        "lib/libshlist/liblist.sh"
> +      ];
> +      interpreter = "${bash}/bin/sh";

The reason I am using `sh` instead of `bash` here is because `mons` is written with for a POSIX compliant shell, not necessary bash.
