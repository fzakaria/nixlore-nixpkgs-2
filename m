From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs
Date: Sun, 08 Oct 2023 15:24:01 +0000
Message-ID: <259725.rc1349713480@nixpkgs.nixlore.dev>
In-Reply-To: <259725.rc1349703815@nixpkgs.nixlore.dev>
References: <259725@nixpkgs.nixlore.dev> <259725.rc1349703815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259725#discussion_r1349713480
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
> @@ -62,8 +63,8 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
>      runHook preInstall
> -    mkdir -p $out/bin
> -    mv bin/{{fir,hls}tool,circt-{as,dis,lsp-server,opt,reduce,translate}} $out/bin
> +    mkdir -p $out
> +    CMAKE_INSTALL_PREFIX=$out cmake --build . --target install --config Release
>      runHook postInstall
>    '';

Thanks for the review!
I just tried removing the installPhase, and it seems to work.
