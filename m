From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: build native modules
Date: Thu, 17 Jun 2021 22:54:21 +0000
Message-ID: <124907.rc654034745@nixpkgs.nixlore.dev>
In-Reply-To: <124907.rc641997339@nixpkgs.nixlore.dev>
References: <124907@nixpkgs.nixlore.dev> <124907.rc641997339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124907#discussion_r654034745
X-GitHub-Login: ghost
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

What should I do about it? Theoretically they belong in buildInputs, but adding them to buildInputs breaks the build (I have no idea why).
