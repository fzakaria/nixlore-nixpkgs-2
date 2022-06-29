From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable HTTP 3 protocol by default
Date: Wed, 29 Jun 2022 20:53:21 +0000
Message-ID: <179579.rc910403904@nixpkgs.nixlore.dev>
In-Reply-To: <179579.rc910259918@nixpkgs.nixlore.dev>
References: <179579@nixpkgs.nixlore.dev> <179579.rc910259918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179579#discussion_r910403904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5208,20 +5208,16 @@ with pkgs;
> [...]
>      zstdSupport = true;
>    } // lib.optionalAttrs (!stdenv.hostPlatform.isStatic) {
>      gssSupport = true;
>      brotliSupport = true;
>    });
>  
> -  curlMinimal = callPackage ../tools/networking/curl { };
> +  curlMinimal = callPackage ../tools/networking/curl { openssl = quictls; };

> In this case, curlMinimal will use openssl, curl will use quictls.

thats a bit better but still it is not very great that we need to use an openssl fork for such a core program.
