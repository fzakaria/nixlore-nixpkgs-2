From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: 1.38.0 -> 1.39.1
Date: Sat, 10 Dec 2022 13:10:11 +0000
Message-ID: <205429.rc1045083780@nixpkgs.nixlore.dev>
In-Reply-To: <205429.patch.8493ebc89ce5@nixpkgs.nixlore.dev>
References: <205429@nixpkgs.nixlore.dev> <205429.patch.8493ebc89ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205429#discussion_r1045083780
X-GitHub-Login: ajs124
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

won't this result in a list of lists?
