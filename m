From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systems/architecture: add nehalem, microarchitecture levels
Date: Fri, 30 Dec 2022 19:28:35 +0000
Message-ID: <208398.rc1059500400@nixpkgs.nixlore.dev>
In-Reply-To: <208398.patch.578334f19b33@nixpkgs.nixlore.dev>
References: <208398@nixpkgs.nixlore.dev> <208398.patch.578334f19b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208398#discussion_r1059500400
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
> @@ -28,6 +29,12 @@ rec {
>      znver1         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2"          "fma"        ];
>      znver2         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2"          "fma"        ];
>      znver3         = [ "sse3" "ssse3" "sse4_1" "sse4_2" "sse4a" "aes" "avx" "avx2"          "fma"        ];
> +    # Microarchitecture levels
> +    # https://en.wikipedia.org/wiki/X86-64#Microarchitecture_levels
> +    x86-64         = [ ];
> +    x86-64-v2      = [ "sse3" "ssse3" "sse4_1" "sse4_2"                                                  ];

missing: `lahf-sahf`, `cmpxchg16b`, `popcnt` AFAIK?

do we know x86_64-v2 processors that **do not have** `aes-ni` ?
