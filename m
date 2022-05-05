From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 21.42.21270 -> 22.17.23034
Date: Thu, 05 May 2022 19:44:38 +0000
Message-ID: <171656.rc866257099@nixpkgs.nixlore.dev>
In-Reply-To: <171656.patch.5966baddb7bb@nixpkgs.nixlore.dev>
References: <171656@nixpkgs.nixlore.dev> <171656.patch.5966baddb7bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171656#discussion_r866257099
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
> @@ -4,29 +4,42 @@
> [...]
> +    rev = "99420daab98998a7e36858befac9c5ed109d4920";
> +    sha256 = "sha256-/vUyL6Wh8hykoGz1QmT1F7lfGDEmG4U3iqmqrJxizOg=";
>    };
>  
>    nativeBuildInputs = [ pkg-config cmake llvm_11.dev ];
>  
> -  buildInputs = [ llvm_11 ];
> +  buildInputs = [ spirv-headers spirv-tools llvm_11 ];

It seems that spirv-tools are used for tests and therefore should be in nativeBuildInputs.
