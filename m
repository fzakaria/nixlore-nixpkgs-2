From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: init at 0.1.0-beta.2
Date: Wed, 14 Sep 2022 10:49:16 +0000
Message-ID: <191129.rc970646848@nixpkgs.nixlore.dev>
In-Reply-To: <191129.patch.cb6c372c1b41@nixpkgs.nixlore.dev>
References: <191129@nixpkgs.nixlore.dev> <191129.patch.cb6c372c1b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191129#discussion_r970646848
X-GitHub-Login: pacien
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

There should be an intermediary directory containing the `.node` files.
Perhaps `$out/lib/matrix-sdk-crypto-nodejs/`.
