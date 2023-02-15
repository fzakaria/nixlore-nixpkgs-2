From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systems/architecture: add nehalem, microarchitecture levels
Date: Wed, 15 Feb 2023 16:12:38 +0000
Message-ID: <208398.rc1107338615@nixpkgs.nixlore.dev>
In-Reply-To: <208398.rc1059500400@nixpkgs.nixlore.dev>
References: <208398@nixpkgs.nixlore.dev> <208398.rc1059500400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208398#discussion_r1107338615
X-GitHub-Login: Shawn8901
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

On my personal opinion the list is okay for what it's used atm in the current design. The only thing that is missing in that PR here is to solve the bootstrapping issue. On the other PR i already posted my solution (https://github.com/NixOS/nixpkgs/commit/e8914d22114cfc9f042937f6e578cab4ed16dd62), that let me build a system without any other hacks. To be full the other added architecture (nahlem) should be added to. I do not know if that is useful input for the PR
