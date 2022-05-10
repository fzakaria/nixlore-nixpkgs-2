From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Tue, 10 May 2022 17:58:50 +0000
Message-ID: <172320.rc869535013@nixpkgs.nixlore.dev>
In-Reply-To: <172320.rc869529919@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev> <172320.rc869529919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#discussion_r869535013
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -98,7 +98,13 @@ in stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  nativeBuildInputs = [ autoPatchelfHook maven makeWrapper wrapGAppsHook jdk ];
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    maven
> +    makeWrapper
> +    (wrapGAppsHook.override { makeBinaryWrapper = makeWrapper; })

So makeBinaryWrapper ends up in cryptomator's nativeBuildInputs without? That should not happen.
