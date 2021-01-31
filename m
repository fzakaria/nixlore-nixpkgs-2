From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Sun, 31 Jan 2021 23:45:57 +0000
Message-ID: <105815.rc567504267@nixpkgs.nixlore.dev>
In-Reply-To: <105815.patch.bacce7e6c36e@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.patch.bacce7e6c36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r567504267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -116,15 +155,23 @@ let
> [...]
> +        # $out/bin/native-image needs zlib to build native executables.
> +        propagatedBuildInputs = [ setJavaClassPath zlib ] ++
> +                                # On Darwin native-image calls clang and it
> +                                # tries to include <Foundation/Foundation.h>,
> +                                # and Interactive Ruby (irb) requires OpenSSL
> +                                # headers.
> +                                lib.optionals stdenv.hostPlatform.isDarwin
> +                                  [ darwin.apple_sdk.frameworks.Foundation openssl ];

```suggestion
        propagatedBuildInputs = [ setJavaClassPath zlib ] ++
        # On Darwin native-image calls clang and it
        # tries to include <Foundation/Foundation.h>,
        # and Interactive Ruby (irb) requires OpenSSL
        # headers.
        lib.optionals stdenv.hostPlatform.isDarwin
          [ Foundation openssl ];
```
