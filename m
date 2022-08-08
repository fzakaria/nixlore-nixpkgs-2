From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: drop `hardeningDisable`
Date: Mon, 08 Aug 2022 10:55:18 +0000
Message-ID: <185312.rc940104527@nixpkgs.nixlore.dev>
In-Reply-To: <185312.patch.06aa7bea5392@nixpkgs.nixlore.dev>
References: <185312@nixpkgs.nixlore.dev> <185312.patch.06aa7bea5392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185312#discussion_r940104527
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

Could we have just a smoke test here, that builds a binary and runs it? Or do you think this is unnecessary because the go compiler itself also builds and run?
