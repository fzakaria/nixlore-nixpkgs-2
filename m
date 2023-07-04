From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.couchbase: 3.2.2 -> 4.1.4
Date: Tue, 04 Jul 2023 13:16:06 +0000
Message-ID: <240673.rc1252018567@nixpkgs.nixlore.dev>
In-Reply-To: <240673.patch.bb829a542803@nixpkgs.nixlore.dev>
References: <240673@nixpkgs.nixlore.dev> <240673.patch.bb829a542803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240673#discussion_r1252018567
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/couchbase/default.nix b/pkgs/development/php-packages/couchbase/default.nix
> @@ -1,34 +1,37 @@
> [...]
> +    hash = "sha256-twu3zYhSCAvjZJl/fp4vzkE4PHw23QzCkfEt6ZOIRtw=";
>    };
>  
> -  configureFlags = [ "--with-couchbase" ];
> +  dontUseCmakeConfigure = true;
>  
> -  buildInputs = [ libcouchbase zlib ];
> +  env.COUCHBASE_CMAKE_EXTRA = "-DCOUCHBASE_CXX_CLIENT_EMBED_MOZILLA_CA_BUNDLE=false -DCMAKE_SKIP_BUILD_RPATH=true -DCMAKE_SKIP_INSTALL_RPATH=true";

We do not want `-DCMAKE_SKIP_BUILD_RPATH=true` but can be used as a work around.

We should not need `-DCMAKE_SKIP_INSTALL_RPATH=true`.
