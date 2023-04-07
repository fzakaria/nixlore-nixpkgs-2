From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cross compilation fixes
Date: Fri, 07 Apr 2023 22:52:23 +0000
Message-ID: <225103.rc1161008908@nixpkgs.nixlore.dev>
In-Reply-To: <225103.patch.4f8d22c137d0@nixpkgs.nixlore.dev>
References: <225103@nixpkgs.nixlore.dev> <225103.patch.4f8d22c137d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225103#discussion_r1161008908
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidfuzz-cpp/default.nix b/pkgs/development/libraries/rapidfuzz-cpp/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>      catch2_3
>    ];
>  
> -  doCheck = true;
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

this is the default so the tests should already have been disabled?
 https://github.com/NixOS/nixpkgs/blob/cf4b4ea59039b689f11413dccacff7b19a6e7e91/pkgs/stdenv/generic/make-derivation.nix#L171
