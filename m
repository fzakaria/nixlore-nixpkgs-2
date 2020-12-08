From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 08 Dec 2020 04:37:35 +0000
Message-ID: <105026.rc538028762@nixpkgs.nixlore.dev>
In-Reply-To: <105026.rc530971064@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.rc530971064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r538028762
X-GitHub-Login: matthewbauer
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

So this could go in "lib/systems/default.nix" (see qemuArch). Might call it something like darwinArch or cctoolsArch.
