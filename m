From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-initrd-ng: use goblin instead of shelling out to patchelf and friends
Date: Tue, 02 Aug 2022 12:33:05 +0000
Message-ID: <183941.rc935529129@nixpkgs.nixlore.dev>
In-Reply-To: <183941.patch.ee3801098158@nixpkgs.nixlore.dev>
References: <183941@nixpkgs.nixlore.dev> <183941.patch.ee3801098158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183941#discussion_r935529129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng-tool.nix b/pkgs/build-support/kernel/make-initrd-ng-tool.nix
> @@ -7,10 +7,11 @@ rustPlatform.buildRustPackage {
>    src = ./make-initrd-ng;
>    cargoLock.lockFile = ./make-initrd-ng/Cargo.lock;
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  passthru.updateScript = ./make-initrd-ng/update.sh;

I don't think that will work if version is not updated.
