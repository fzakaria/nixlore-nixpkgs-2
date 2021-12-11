From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Sat, 11 Dec 2021 04:46:56 +0000
Message-ID: <95831.rc767088988@nixpkgs.nixlore.dev>
In-Reply-To: <95831.patch.fd51177e5c91@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.patch.fd51177e5c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r767088988
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28124,8 +28124,10 @@ with pkgs;
>      jdk = jdk8;
>    };
>  
> -  rstudio-server = callPackage ../applications/editors/rstudio/server.nix {
> +  rstudio-server = callPackage ../applications/editors/rstudio {
> +    inherit (stdenv) mkDerivation;
>      jdk = jdk8;
> +    server = true;

this server argument probably needs to get passed to the wrapper as well, although perhaps merging the two wrapper files is coming in the next commit.
