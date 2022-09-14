From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ante: init at unstable-2022-08-22
Date: Wed, 14 Sep 2022 11:55:02 +0000
Message-ID: <187607.rc970708552@nixpkgs.nixlore.dev>
In-Reply-To: <187607.rc969911075@nixpkgs.nixlore.dev>
References: <187607@nixpkgs.nixlore.dev> <187607.rc969911075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187607#discussion_r970708552
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ante/default.nix b/pkgs/development/compilers/ante/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "jfecher";
> +    repo = "ante";
> +    rev = "8b708d549c213c34e4ca62d31cf0dd25bfa7b548";
> +    sha256 = "sha256-s8nDuG32lI4pBLsOzgfyUGpc7/r0j4EhzH54ErBK7A0=";
> +  };
> +  cargoSha256 = "sha256-29D7kPG7vop9lIxWQnaHkCTRY8YsCjERRCOvbU7oemQ=";
> +
> +  nativeBuildInputs = [ llvmPackages_13.llvm ];

It does build without that package listed there, but I feel like it might be confusing to only include the reference to the package in an environment variable in the `preBuild` hook, and there might be more things depending on the specific version of `llvmPackages` in the future.
