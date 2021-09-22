From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Wed, 22 Sep 2021 04:49:54 +0000
Message-ID: <136095.rc713588145@nixpkgs.nixlore.dev>
In-Reply-To: <136095.rc712104703@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev> <136095.rc712104703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#discussion_r713588145
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agg/default.nix b/pkgs/development/libraries/agg/default.nix
> @@ -22,7 +32,11 @@ stdenv.mkDerivation rec {
>      sh autogen.sh
>    '';
>  
> -  configureFlags = [ "--x-includes=${libX11.dev}/include" "--x-libraries=${libX11.out}/lib" "--enable-examples=no" ];
> +  configureFlags = lib.optionals stdenv.isLinux [
> +    "--x-includes=${lib.getDev libX11}/include"
> +    "--x-libraries=${lib.getLib libX11}/lib"
> +    "--enable-examples=no"

I'm not really sure since I don't know much about agg, but assuming from the original diff, I think it does.
