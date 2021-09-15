From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Wed, 15 Sep 2021 03:14:46 +0000
Message-ID: <127790.rc708804375@nixpkgs.nixlore.dev>
In-Reply-To: <127790.rc708177686@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev> <127790.rc708177686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#discussion_r708804375
X-GitHub-Login: PhDyellow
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

I cannot make the shell work without these changes, and @jbedo has confirmed that this is expected behaviour in Nix. Getting cacert and nix into stdenv is obviously outside the scope of this PR. Marking this as resolved.
