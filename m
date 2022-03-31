From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-cadet-pinball: fix darwin build
Date: Thu, 31 Mar 2022 12:51:08 +0000
Message-ID: <166506.rc839567913@nixpkgs.nixlore.dev>
In-Reply-To: <166506.patch.d066c1229893@nixpkgs.nixlore.dev>
References: <166506@nixpkgs.nixlore.dev> <166506.patch.d066c1229893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166506#discussion_r839567913
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-cadet-pinball/default.nix b/pkgs/games/space-cadet-pinball/default.nix
> @@ -38,15 +38,21 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  postInstall = ''
> +  preBuild = ''
>      mkdir -p $out/lib/SpaceCadetPinball
> +    mkdir -p $out/bin
> +  '';
> +
> +  installPhase = ''

This is missing `runHook preInstall` and `runHook postInstall`

And yeah this PR disables the linux build as mentioned in https://github.com/NixOS/nixpkgs/pull/166506/files#r839101073 :-(
