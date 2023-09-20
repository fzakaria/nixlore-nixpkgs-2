From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.packages.{box,castor}: build from source
Date: Wed, 20 Sep 2023 06:25:00 +0000
Message-ID: <255731.rc1331060016@nixpkgs.nixlore.dev>
In-Reply-To: <255731@nixpkgs.nixlore.dev>
References: <255731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255731#discussion_r1331060016
X-GitHub-Login: drupol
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

The attribute `composerLock` is missing.

Context: https://github.com/phpro/grumphp/issues/1095

Possible solution:

```
  composerLock = fetchurl {
    url = "https://github.com/phpro/grumphp-shim/raw/695f2f0be5f2790242c362e8b79d3f92c276c9a1/phar.composer.lock";
    hash = "sha256-XeWDUQUnUEOCtT+wjmR0kXikGHdE336KXglTfzfVVQo=";
  };
```
