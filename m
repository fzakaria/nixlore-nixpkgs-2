From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Tue, 10 May 2022 18:34:57 +0000
Message-ID: <172320.rc869565532@nixpkgs.nixlore.dev>
In-Reply-To: <172320.rc869529919@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev> <172320.rc869529919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#discussion_r869565532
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

Then let's call the other makeShellWrapper so people can decide which one they want to use if they feel like it. That would make this override superfluous.
