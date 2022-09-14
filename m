From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: init at 0.1.0-beta.2
Date: Wed, 14 Sep 2022 11:54:52 +0000
Message-ID: <191129.rc970708386@nixpkgs.nixlore.dev>
In-Reply-To: <191129.rc970646848@nixpkgs.nixlore.dev>
References: <191129@nixpkgs.nixlore.dev> <191129.rc970646848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191129#discussion_r970708386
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

Probably best to copy the bindings too, and with it, move to `$out/lib/node_modules` since that now makes sense to use?

> so that's indeed not an usual library from which files are
automatically discovered

Was this agreeing with my point, or disagreeing with it?
