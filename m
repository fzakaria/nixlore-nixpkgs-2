From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nailgun: split into client and server
Date: Sat, 07 Jan 2023 21:15:44 +0000
Message-ID: <204732.rc1064047951@nixpkgs.nixlore.dev>
In-Reply-To: <204732.rc1063514079@nixpkgs.nixlore.dev>
References: <204732@nixpkgs.nixlore.dev> <204732.rc1063514079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204732#discussion_r1064047951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nailgun/default.nix b/pkgs/development/tools/nailgun/default.nix
> @@ -8,33 +8,56 @@ let
> [...]
> -  };
> +  license = lib.licenses.asl20;
> +  homepage = "http://www.martiansoftware.com/nailgun/";
> +  platforms = lib.platforms.linux;
> +  maintainers = with lib.maintainers; [ ];
>  
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  server = runCommand "nailgun-server-${version}" {

You can disabling unpacking with ``dontUnpack = true``.
