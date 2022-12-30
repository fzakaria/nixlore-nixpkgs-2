From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systems/architecture: add nehalem, microarchitecture levels
Date: Fri, 30 Dec 2022 23:38:37 +0000
Message-ID: <208398.rc1059548384@nixpkgs.nixlore.dev>
In-Reply-To: <208398.rc1059500400@nixpkgs.nixlore.dev>
References: <208398@nixpkgs.nixlore.dev> <208398.rc1059500400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208398#discussion_r1059548384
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

i am not sure but about the other instruction lists, isnt that thing just used to check  `stdenv.hostPlatform.**Support`? If thats the case it would not give not much benefit to add those instructions if we do not check for their respective feature on any package. If we add a complete list of instructions (independent if we are using them for a feature check) we will also have to re-work all of the listed cpu tyes, as they are also missing those instructions (including alot others like the mentioned `aes-ni` etc).
As far as i can see and please correct me if i am wrong on that, those feature list is not really passed to the compiler (in general), they get the march and mtune values and do then pick for the right instructions aint they?
