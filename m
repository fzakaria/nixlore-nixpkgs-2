From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: 2.10.2 -> 3.5.0, pythonPackages.pulsar: init at 3.4.1
Date: Fri, 22 Mar 2024 12:57:23 +0000
Message-ID: <243288.rc1535531563@nixpkgs.nixlore.dev>
In-Reply-To: <243288.patch.8873c496a20a@nixpkgs.nixlore.dev>
References: <243288@nixpkgs.nixlore.dev> <243288.patch.8873c496a20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243288#discussion_r1535531563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpulsar/default.nix b/pkgs/development/libraries/libpulsar/default.nix
> @@ -37,48 +35,39 @@ let
> [...]
> +  defaultOptionals = [ protobuf ]
>      ++ lib.optional snappySupport snappy.dev
>      ++ lib.optional zlibSupport zlib
>      ++ lib.optional zstdSupport zstd
> -    ++ lib.optional log4cxxSupport log4cxx;
> +    ++ lib.optional log4cxxSupport log4cxx
> +    ++ lib.optional asioSupport asio
> +    ++ lib.optional (asioSupport == false) boost180;

```suggestion
    ++ lib.optional (!asioSupport) boost180;
```
