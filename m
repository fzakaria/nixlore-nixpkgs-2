From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: init at 2.9.1
Date: Sun, 30 Jan 2022 19:20:38 +0000
Message-ID: <149751.rc795236824@nixpkgs.nixlore.dev>
In-Reply-To: <149751.patch.d59d843f217c@nixpkgs.nixlore.dev>
References: <149751@nixpkgs.nixlore.dev> <149751.patch.d59d843f217c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149751#discussion_r795236824
X-GitHub-Login: ius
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

Doesn't `lib.optional` return a list of lists like this?
→ `lib.optionals`

Same for other invocations.
