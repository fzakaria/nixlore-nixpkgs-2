From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Mon, 25 Oct 2021 01:23:24 +0000
Message-ID: <142301.rc735204142@nixpkgs.nixlore.dev>
In-Reply-To: <142301.rc733584553@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.rc733584553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r735204142
X-GitHub-Login: legendofmiracles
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

I also cannot reproduce this with aarch64-multiplatform; @Artturin, are you sure it works without?
