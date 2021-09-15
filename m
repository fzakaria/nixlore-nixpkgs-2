From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Wed, 15 Sep 2021 01:50:57 +0000
Message-ID: <127790.rc708776644@nixpkgs.nixlore.dev>
In-Reply-To: <127790.rc708177686@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev> <127790.rc708177686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#discussion_r708776644
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-shell.nix b/pkgs/development/r-modules/generate-shell.nix
> @@ -5,13 +5,18 @@ stdenv.mkDerivation {
>  
>    buildCommand = "exit 1";
>  
> -  buildInputs = [ wget ];
> +  buildInputs = [
> +    wget
> +    cacert
> +    nix

> Aren't cacert and nix part of the stdenv?

They are not. I'm a little surprised wget doesn't link to cacert as a fallback though.
