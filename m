From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.51.0 -> 1.52.0
Date: Sat, 08 May 2021 18:41:06 +0000
Message-ID: <122110.rc628782474@nixpkgs.nixlore.dev>
In-Reply-To: <122110.rc628713387@nixpkgs.nixlore.dev>
References: <122110@nixpkgs.nixlore.dev> <122110.rc628713387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122110#discussion_r628782474
X-GitHub-Login: jonringer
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

Also, I don't think having libiconv as a buildInput will bloat too much, as the likelihood of another package requiring it should be very high.
