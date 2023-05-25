From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.cudnn: version bumps; remove patch from name
Date: Thu, 25 May 2023 19:35:38 +0000
Message-ID: <233851.rc1205933242@nixpkgs.nixlore.dev>
In-Reply-To: <233851.rc1205881699@nixpkgs.nixlore.dev>
References: <233851@nixpkgs.nixlore.dev> <233851.rc1205881699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233851#discussion_r1205933242
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -291,6 +291,10 @@ backendStdenv.mkDerivation rec {
>    '' + lib.optionalString (lib.versionOlder version "8.0") ''
>      # Hack to fix building against recent Glibc/GCC.
>      echo "NIX_CFLAGS_COMPILE+=' -D_FORCE_INLINES'" >> $out/nix-support/setup-hook
> +  ''
> +  # 11.8 includes a broken symlink, include/include, pointing to targets/x86_64-linux/include
> +  + lib.optionalString (lib.versionAtLeast version "11.8" && (lib.versionOlder version "12.0")) ''

Yes, I somehow forgot that they're strings and we can compare them directly.

I'll submit a separate PR for `cudatoolkit` because it really is unrelated to the CUDNN bump.
