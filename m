From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Wed, 03 May 2023 07:40:18 +0000
Message-ID: <227753.rc1183339192@nixpkgs.nixlore.dev>
In-Reply-To: <227753.rc1175757729@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev> <227753.rc1175757729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#discussion_r1183339192
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +          (nameValuePair "libzstd.1.dylib" zstd)
> +          (nameValuePair "liblz4.1.dylib" lz4)
> +        ]);
> +    in
> +    ''
> +      install_name_tool${args} $out/lib/php/extensions/relay.so
> +    ''
> +  else

So I've done some digging on why this doesn't work and as can be seen here https://github.com/NixOS/nixpkgs/blob/d7d3821ab83260e5b9d376b39fa139989c61c978/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh#L9-L10 it looks like fixDarwinDylibNames just turns relative deps to absolute 

This is proven by checking https://github.com/NixOS/nixpkgs/blob/d7d3821ab83260e5b9d376b39fa139989c61c978/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh#L20 where this is obvious. What is needed for Relay is stuff like map libcrypto to openssl_1_1, so simple path manipulation doesn't cut it, even target file name changes.

So can we unblock this PR and merge it?
