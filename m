From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nailgun: split into client and server
Date: Fri, 06 Jan 2023 15:59:16 +0000
Message-ID: <204732.rc1063560249@nixpkgs.nixlore.dev>
In-Reply-To: <204732.rc1063514079@nixpkgs.nixlore.dev>
References: <204732@nixpkgs.nixlore.dev> <204732.rc1063514079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204732#discussion_r1063560249
X-GitHub-Login: rhendric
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

How would that work? There's no `src` for this; the default builder fails with `variable $src or $srcs should point to the source` when I leave it blank. Should I, like, disable phases until it works or something?
