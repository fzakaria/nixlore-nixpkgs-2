From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.51.0 -> 1.52.0
Date: Sat, 08 May 2021 08:39:58 +0000
Message-ID: <122110.rc628722267@nixpkgs.nixlore.dev>
In-Reply-To: <122110.rc628713387@nixpkgs.nixlore.dev>
References: <122110@nixpkgs.nixlore.dev> <122110.rc628713387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122110#discussion_r628722267
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -117,7 +118,9 @@ stdenv.mkDerivation ((removeAttrs args ["depsExtraArgs"]) // lib.optionalAttrs u
>      rustc
>    ];
>  
> -  buildInputs = buildInputs ++ lib.optional stdenv.hostPlatform.isMinGW windows.pthreads;
> +  buildInputs = buildInputs
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]

I tend to agree if this is a dependency of the rust stdlib, otherwise I would keep it rather explicit than bloating the default closure size.. What part in `fd` and `ripgrep` depends on `libiconv`?
