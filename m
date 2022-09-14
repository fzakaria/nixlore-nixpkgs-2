From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: init at 0.1.0-beta.2
Date: Wed, 14 Sep 2022 10:57:17 +0000
Message-ID: <191129.rc970654422@nixpkgs.nixlore.dev>
In-Reply-To: <191129.rc970164176@nixpkgs.nixlore.dev>
References: <191129@nixpkgs.nixlore.dev> <191129.rc970164176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191129#discussion_r970654422
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/napi-rs-cli/default.nix b/pkgs/development/tools/napi-rs-cli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +
> +    cp scripts/index.js "$out"

Might be better to just mimic the paths we do for other Node packages -- that is, `$out/lib/node_modules/@napi-rs/cli/scripts/index.js`? Not sure, maybe the `package.json` should be copied then.

> The wrapper script stays in `$out/bin`.

I know -- GitHub's review UI is weird, but I was only taking about that one line.
