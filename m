From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.51.0 -> 1.52.0
Date: Sat, 08 May 2021 09:30:59 +0000
Message-ID: <122110.rc628727529@nixpkgs.nixlore.dev>
In-Reply-To: <122110.rc628713387@nixpkgs.nixlore.dev>
References: <122110@nixpkgs.nixlore.dev> <122110.rc628713387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122110#discussion_r628727529
X-GitHub-Login: happysalada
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

I haven't been able to pinpoint it, but I think it's clap.
I've made the fix to about 10 packages so far. I don't mind, the only problem is that for some of them, people don't spot the breakage, until somebody running on darwin comes along.
