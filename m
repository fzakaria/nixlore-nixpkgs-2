From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: introduce roc-toolkit support
Date: Sat, 01 Jan 2022 17:56:13 +0000
Message-ID: <153087.rc777126430@nixpkgs.nixlore.dev>
In-Reply-To: <153087.rc777125914@nixpkgs.nixlore.dev>
References: <153087@nixpkgs.nixlore.dev> <153087.rc777125914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153087#discussion_r777126430
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openfec/default.nix b/pkgs/development/libraries/openfec/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    mkdir -p $dev/include
> +    cd ..
> +    cp -R src/* $dev/include
> +    find $dev/include -type f -a ! -iname '*.h' -delete
> +
> +    mkdir -p $out/lib $dev
> +    cd bin/Release
> +    install -D -m755 -t $out/lib libopenfec${stdenv.hostPlatform.extensions.sharedLibrary}

I've reworked this. How does it look now?
