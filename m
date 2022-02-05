From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Sat, 05 Feb 2022 23:26:47 +0000
Message-ID: <158098.rc800108257@nixpkgs.nixlore.dev>
In-Reply-To: <158098.rc800106136@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.rc800106136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r800108257
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/php-parallel-lint/default.nix b/pkgs/development/php-packages/php-parallel-lint/default.nix
> @@ -1,40 +1,31 @@
> [...]
> -  ];
> +  dontUnpack = true;
>  
> -  buildPhase = ''
> -    composer dump-autoload
> -    box build
> -  '';
> +  nativeBuildInputs = [ makeWrapper ];

I mostly do not agree and I will make my point, perhaps this is something I don't understand yet.

First, I don't think that these PHP projects should be packaged in Nix. I was surprised to see that they were available at first.
Why? They are available through `composer` and as a `phar`.

Second, let's say that we decide to bundle this package in Nix, then I don't think it's up to us to build it.
There is a phar provided by the vendor, we should use it.

Third, the issue you're mentioning is in your project, not in Nix, so, maybe we should mitigate and fix the issue you had in your package.

Last but not least, in order to unify and simplify things, it's always nice to have the same building procedure for all projects.
Then, if we decide to build this PHP project, then we should also decide to do it for all the others that are in nixpkgs (phpstan, psalm, etc etc).

Anyway. I'm in this community since not so long ago so my voice would not weight in the balance, but this is what I think as a PHP developer.
