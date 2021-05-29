From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: build native modules
Date: Sat, 29 May 2021 23:56:06 +0000
Message-ID: <124907.rc641997339@nixpkgs.nixlore.dev>
In-Reply-To: <124907.patch.297cd8aaf845@nixpkgs.nixlore.dev>
References: <124907@nixpkgs.nixlore.dev> <124907.patch.297cd8aaf845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124907#discussion_r641997339
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -20,9 +22,64 @@ in mkYarnPackage rec {
> [...]
> +  yarnLock = ./element-desktop-yarn.lock;
>    yarnNix = ./element-desktop-yarndeps.nix;
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +    python3 rustc cargo rustPlatform.cargoSetupHook pkg-config yarn
> +    sqlcipher libsecret # FIXME this should be in buildInputs

nit: which dependency is this comment referring to?
