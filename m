From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Wed, 15 Sep 2021 00:43:03 +0000
Message-ID: <127790.rc708754178@nixpkgs.nixlore.dev>
In-Reply-To: <127790.rc708177686@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev> <127790.rc708177686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#discussion_r708754178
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

I couldn't get `generate-R-packages.R` to run without `cacert` and `nix`. 

`nix-shell generate-shell.nix` had access to the system packages, so SSL calls worked, but I hadn't updated NixOS in  a little while, and there was a mismatch in GLIBC, so `nix-hash` would not run.

`nix-shell --pure generate-shell` couldn't access the system certificates, so network calls failed due to missing SSL certificates. I think `nix-hash` was missing too. I'll check, but it might be a little while, I recently gc'd my nix store.
