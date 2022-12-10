From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: 1.38.0 -> 1.39.1
Date: Sat, 10 Dec 2022 14:19:37 +0000
Message-ID: <205429.rc1045091324@nixpkgs.nixlore.dev>
In-Reply-To: <205429.rc1045083780@nixpkgs.nixlore.dev>
References: <205429@nixpkgs.nixlore.dev> <205429.rc1045083780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205429#discussion_r1045091324
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
> @@ -1078,9 +1078,9 @@ lib.composeManyExtensions [
>  
>            buildInputs = old.buildInputs or [ ] ++ [
>              pkgs.which
> -          ] ++ lib.optionals enableGhostscript [
> +          ] ++ lib.optional enableGhostscript [
>              pkgs.ghostscript
> -          ] ++ lib.optionals stdenv.isDarwin [
> +          ] ++ lib.optional stdenv.isDarwin [

Indeed it will, I've audited all overrides for the same problem and found a few more which have all been corrected.
