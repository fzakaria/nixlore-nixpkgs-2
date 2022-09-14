From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: init at 0.1.0-beta.2
Date: Wed, 14 Sep 2022 11:47:48 +0000
Message-ID: <191129.rc970700868@nixpkgs.nixlore.dev>
In-Reply-To: <191129.rc970646848@nixpkgs.nixlore.dev>
References: <191129@nixpkgs.nixlore.dev> <191129.rc970646848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191129#discussion_r970700868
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

If I recall correcly, this node package installs some native `.node` files
alongside an `index.js` which loads them from the same location or from known
node module paths.

As you [remarked], it could be a good idea to mimick the node output paths.

[remarked]: https://github.com/NixOS/nixpkgs/pull/191129#discussion_r970654422

Though this package only seems to generate the native `.node` files which are
then copied and merged with the other files of the same library in consuming
packages, so that's indeed not an usual library from which files are
automatically discovered.
