From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Thu, 08 Sep 2022 17:38:44 +0000
Message-ID: <172347.rc966248120@nixpkgs.nixlore.dev>
In-Reply-To: <172347.patch.b1149dc3031f@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev> <172347.patch.b1149dc3031f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#discussion_r966248120
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -61,13 +61,15 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" ] ++ lib.optionals buildDocs [ "man" "info" ];
>    setOutputFlags = false;
>  
> -  setupHook = ./setup-hook.sh;
> +  setupHooks = [
> +    ./setup-hook.sh
> +    ./check-pc-files.sh

Can we put everything in the main setup hook? It's much easier to browse all the stdenv magic in one predictable place.
