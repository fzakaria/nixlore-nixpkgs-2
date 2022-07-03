From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: 2.2.4 -> 2.2.6
Date: Sun, 03 Jul 2022 23:22:06 +0000
Message-ID: <179949.rc912549209@nixpkgs.nixlore.dev>
In-Reply-To: <179949.patch.7a1c2f780887@nixpkgs.nixlore.dev>
References: <179949@nixpkgs.nixlore.dev> <179949.patch.7a1c2f780887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179949#discussion_r912549209
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/common.nix b/pkgs/development/compilers/sbcl/common.nix
> @@ -21,7 +22,8 @@ stdenv.mkDerivation rec {
>      inherit sha256;
>    };
>  
> -  buildInputs = [texinfo];
> +  nativeBuildInputs = [ texinfo ];
> +  buildInputs = lib.optionals coreCompression [ zstd ];

In principle we could also support it for < 2.2.6 using `zlib` (although maybe not turn on by default).
