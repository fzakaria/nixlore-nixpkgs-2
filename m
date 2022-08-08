From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: drop `hardeningDisable`
Date: Mon, 08 Aug 2022 11:56:33 +0000
Message-ID: <185312.rc940153168@nixpkgs.nixlore.dev>
In-Reply-To: <185312.rc940104527@nixpkgs.nixlore.dev>
References: <185312@nixpkgs.nixlore.dev> <185312.rc940104527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185312#discussion_r940153168
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
> @@ -245,21 +125,15 @@ stdenv.mkDerivation rec {
> [...]
> +    ./make.bash
> +    popd
> +    runHook postBuild
>    '';
>  
> -  doCheck = stdenv.hostPlatform == stdenv.targetPlatform && !stdenv.isDarwin;
> -
> -  checkPhase = ''

Ok. Something that requires cgo might be nice to have, to make it a bit less trivial.
