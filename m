From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Fri, 09 Sep 2022 21:37:59 +0000
Message-ID: <172347.rc967499083@nixpkgs.nixlore.dev>
In-Reply-To: <172347.rc966248120@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev> <172347.rc966248120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#discussion_r967499083
X-GitHub-Login: Artturin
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

Its a separate hook and there's no reason to keep them in the same file

all hooks can be found with `fd --type f "hook.sh"`
