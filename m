From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Tue, 26 Oct 2021 22:14:45 +0000
Message-ID: <142301.rc736961903@nixpkgs.nixlore.dev>
In-Reply-To: <142301.rc733584553@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.rc733584553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r736961903
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
> @@ -29,8 +29,8 @@ buildPythonPackage rec {
>    ];
>  
>    propagatedBuildInputs = [
> -    six
> -  ];
> +    cffi
> +  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ six ];

six is needed even when not cross-compiling (ripgrep through the build deriv) so make it unconditional
