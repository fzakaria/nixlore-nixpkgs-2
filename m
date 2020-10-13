From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: move fixDarwinDylibNames to nativeBuildInputs
Date: Tue, 13 Oct 2020 21:05:56 +0000
Message-ID: <100388.rc504258155@nixpkgs.nixlore.dev>
In-Reply-To: <100388.patch.5b5d38a7e7a5@nixpkgs.nixlore.dev>
References: <100388@nixpkgs.nixlore.dev> <100388.patch.5b5d38a7e7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100388#discussion_r504258155
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudolikeaboss/default.nix b/pkgs/tools/security/sudolikeaboss/default.nix
> @@ -19,9 +19,11 @@ buildGoPackage rec {
>  
>    propagatedBuildInputs = with darwin.apple_sdk.frameworks; [
>      Cocoa
> -    fixDarwinDylibNames
>    ];
>  
> +  propagatedNativeBuildInputs =

This should never be propagated, that makes it impossible to build libraries with rpath or executable relative references when this is a dependency.
