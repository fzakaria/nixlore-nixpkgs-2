From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.packages.{box,castor}: build from source
Date: Sun, 24 Sep 2023 16:15:35 +0000
Message-ID: <255731.rc1335212053@nixpkgs.nixlore.dev>
In-Reply-To: <255731.rc1331060016@nixpkgs.nixlore.dev>
References: <255731@nixpkgs.nixlore.dev> <255731.rc1331060016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255731#discussion_r1335212053
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
> @@ -1,32 +1,24 @@
> [...]
> +    owner = "phpro";
> +    repo = "grumphp";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-gQs05nrKh1A6N6xmoPayqoqFZdV2zK/2UAg6ZkpDzBs=";
>    };
>  
> -  dontUnpack = true;
> +  vendorHash = "sha256-iaLhs1lKo4X2ix6WjtgJDKc2NiPQpOlwrSR8ois6aaM=";

Well, it does build for me from this commit that is pushed. I tested adding the following `installPhase`: `ls; exit 1` and there's a `composer.lock` in there. So I guess they have added it to the release tarball?
