From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] haskellPackages: update stackage and hackage
Date: Mon, 02 Oct 2023 07:09:47 +0000
Message-ID: <255037.rc1342341461@nixpkgs.nixlore.dev>
In-Reply-To: <255037.patch.4ad7a433efd9@nixpkgs.nixlore.dev>
References: <255037@nixpkgs.nixlore.dev> <255037.patch.4ad7a433efd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255037#discussion_r1342341461
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
> @@ -272,4 +272,12 @@ self: super: {
>  
>    # The curl executable is required for withApplication tests.
>    warp_3_3_28 = addTestToolDepend pkgs.curl super.warp_3_3_28;
> +
> +  # The NCG backend for aarch64 generates invalid jumps in some situations,

Thanks for trying to workaround this 👍

I've run this patch and it seems llvm is not bundled with GHC out of the box:
```
error: builder for '/nix/store/li6pxwch6qd1q64qfqwlqgbnx7lkapfk-tls-1.6.0.drv' failed with exit code 1;
       last 10 log lines:
       >              Make sure you have installed LLVM between [11 and 16)
       >
       > <no location info>: error: could not execute: opt
       > [38 of 64] Compiling Network.TLS.X509 ( Network/TLS/X509.hs, dist/build/Network/TLS/X509.o, dist/build/Network/TLS/X509.dyn_o )
       >
       > <no location info>: error:
       >     Warning: Couldn't figure out LLVM version!
       >              Make sure you have installed LLVM between [11 and 16)
       >
       > <no location info>: error: could not execute: opt
       For full logs, run 'nix log /nix/store/li6pxwch6qd1q64qfqwlqgbnx7lkapfk-tls-1.6.0.drv'.
error: 1 dependencies of derivation '/nix/store/23rf1vax67xwplhri48dwqxw3q8h5w8v-ghc-9.6.3-with-packages.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n6zji35ciqqwsb5fm6g49s8g4lfv02fa-devenv-profile.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jb0z19rsm3fvk4ycc80my1wxdp0zv5k0-devenv-shell-env.drv' failed to build
```
