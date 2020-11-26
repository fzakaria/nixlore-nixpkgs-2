From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 26 Nov 2020 11:43:16 +0000
Message-ID: <105026.rc530971064@nixpkgs.nixlore.dev>
In-Reply-To: <105026.patch.772b66531ac7@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.patch.772b66531ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r530971064
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -316,6 +316,17 @@ stdenv.mkDerivation {
>        substituteAll ${../wrapper-common/utils.bash} $out/nix-support/utils.bash
>      ''
>  
> +    + optionalString stdenv.targetPlatform.isDarwin (
> +      let
> +        platformArch = { parsed, ... }: {

This pattern is repeated often. What's the correct home for this?
