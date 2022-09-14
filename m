From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: init at 0.1.0-beta.2
Date: Wed, 14 Sep 2022 10:57:35 +0000
Message-ID: <191129.rc970654685@nixpkgs.nixlore.dev>
In-Reply-To: <191129.rc970646848@nixpkgs.nixlore.dev>
References: <191129@nixpkgs.nixlore.dev> <191129.rc970646848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191129#discussion_r970654685
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/matrix-sdk-crypto-nodejs/default.nix b/pkgs/development/libraries/matrix-sdk-crypto-nodejs/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/lib"
> +    cp matrix-sdk-crypto.*.node "$out/lib"

I disagree -- why do you think this? Seems like it would just add another directory level for no reason, especially since it's standard for all binaries of a library to go into `$out/lib` without any directory. Sure, it's not a "normal" library, but I think it's fine being there.

Happy to hear your point of view on it, though!
