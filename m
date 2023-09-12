From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: add darwin support
Date: Tue, 12 Sep 2023 18:45:16 +0000
Message-ID: <254788.rc1323429298@nixpkgs.nixlore.dev>
In-Reply-To: <254788.patch.495afc107139@nixpkgs.nixlore.dev>
References: <254788@nixpkgs.nixlore.dev> <254788.patch.495afc107139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254788#discussion_r1323429298
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
> @@ -1,51 +1,109 @@
> [...]
> +    maintainers = with maintainers; [ ryneeverett alyaeanyx ];
> +    platforms = [ "x86_64-darwin" "x86_64-linux" "aarch64-darwin" ];
>    };
>  
> -  dontUnpack = true;
> -  dontConfigure = true;
> -  dontBuild = true;
> +  linux = stdenv.mkDerivation rec {

It's common practice to use `if` cases to distinguish between different platforms instead of defining attrsets, e.g. `installPhase = if stdenv.isDarwin then x else y`
