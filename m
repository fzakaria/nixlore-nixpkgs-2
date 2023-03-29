From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Wed, 29 Mar 2023 13:09:10 +0000
Message-ID: <223664.rc1151918930@nixpkgs.nixlore.dev>
In-Reply-To: <223664.patch.bd62420fd387@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.patch.bd62420fd387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1151918930
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
> @@ -30,11 +31,11 @@ backendStdenv.mkDerivation {
> [...]
> -    # autoPatchelfHook will search for a libstdc++ and we're giving it a
> -    # "compatible" libstdc++ from the same toolchain that NVCC uses.
> -    #
> +    # autoPatchelfHook will search for a libstdc++ and we're giving it
> +    # one that is compatible with the rest of nixpkgs, even when
> +    # nvcc forces us to use an older gcc
>      # NB: We don't actually know if this is the right thing to do
> -    backendStdenv.cc.cc.lib

I probably should leave a warning somewhere, but if one accidentally uses `backendStdenv.cc.cc.lib` they'll end up breaking things by linking against the old `libstdc++`: `.lib` is just an output that `cc` happens to have, and `wrapCCWith` doesn't expose any passthru for `libcxx`
