From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Fri, 09 Sep 2022 16:35:40 +0000
Message-ID: <172347.rc967266209@nixpkgs.nixlore.dev>
In-Reply-To: <172347.rc966248120@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev> <172347.rc966248120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#discussion_r967266209
X-GitHub-Login: SuperSandro2000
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

because it is a hook and hooks mostly end in ``-hook.sh``
