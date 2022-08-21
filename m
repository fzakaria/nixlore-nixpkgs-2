From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terra: 1.0.4 -> 1.0.5
Date: Sun, 21 Aug 2022 01:03:31 +0000
Message-ID: <187065.rc950767082@nixpkgs.nixlore.dev>
In-Reply-To: <187065.patch.e1a705d11131@nixpkgs.nixlore.dev>
References: <187065@nixpkgs.nixlore.dev> <187065.patch.e1a705d11131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187065#discussion_r950767082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -30,17 +32,17 @@ let
> [...]
>      rev = "release-${version}";
> -    sha256 = "07715qsc316h0mmsjifr1ja5fbp216ji70hpq665r0v5ikiqjfsv";
> +    sha256 = "080h718y3r3ca6jlxc985g3dac4q5ysqcalg3h0jl9bxm6rssv50";
>    };
>  
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ llvmMerged ncurses libxml2 ] ++ lib.optional enableCUDA cuda;
> +  buildInputs = [ llvmMerged ncurses libxml2 ] ++ lib.optionals enableCUDA [ cuda ] ++ lib.optionals stdenv.isDarwin [ libobjc Cocoa Foundation ];

```suggestion
  buildInputs = [ llvmMerged ncurses libxml2 ]
    ++ lib.optionals enableCUDA [ cuda ]
    ++ lib.optionals stdenv.isDarwin [ libobjc Cocoa Foundation ];
```
