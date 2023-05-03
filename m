From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Wed, 03 May 2023 12:31:02 +0000
Message-ID: <227753.rc1183622292@nixpkgs.nixlore.dev>
In-Reply-To: <227753.rc1175757729@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev> <227753.rc1175757729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#discussion_r1183622292
X-GitHub-Login: jtojnar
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

I would not block on this but it might be nice to include this info about what it is doing in a comment, to preclude future questions about why `fixDarwinDylibNames` is not enough.
