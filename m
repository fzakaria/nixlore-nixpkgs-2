From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: init at 2.9.1
Date: Wed, 16 Feb 2022 23:59:10 +0000
Message-ID: <149751.rc808554821@nixpkgs.nixlore.dev>
In-Reply-To: <149751.rc795236824@nixpkgs.nixlore.dev>
References: <149751@nixpkgs.nixlore.dev> <149751.rc795236824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149751#discussion_r808554821
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpulsar/default.nix b/pkgs/development/libraries/libpulsar/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  };
> +
> +  sourceRoot = "apache-pulsar-${version}-src/pulsar-client-cpp";
> +
> +  # clang-tools needed for clang-format etc
> +  # filter out null values so users can override optional values(such as gtest)
> +  nativeBuildInputs = lib.filter (x: x != null) ([ cmake boost protobuf python3 pkg-config gtest ]
> +    ++ lib.optional stdenv.isDarwin [ clang clangTools ]

I got rid of this function and added some arguments such as `snappySupport`. Then used `lib.optional`. I also got rid of the `null` defaults as they were superfluous.
