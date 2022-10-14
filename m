From: "SichangHe" <SichangHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exa failed to build on macOS; problem probably with unicode-collaction
Date: Fri, 14 Oct 2022 14:33:29 +0000
Message-ID: <193092.c1279092889@nixpkgs.nixlore.dev>
In-Reply-To: <193092@nixpkgs.nixlore.dev>
References: <193092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193092#issuecomment-1279092889
X-GitHub-Login: SichangHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gave an error, and then worked.
```shell
❯ sudo nix-store --verify
Password:
warning: $HOME ('/Users/user_name') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
reading the Nix store...
checking path existence...
path '/nix/store/4x7qf81140kbmgm6im7gkgp702lajbc8-unicode-collation-0.1.3.2.tar.gz' disappeared, removing from database...
path '/nix/store/72j3inbimxybrwrz7sk72wip004vsil1-node-v18.9.1.tar.xz' disappeared, removing from database...
path '/nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz' disappeared, removing from database...
path '/nix/store/af3f16zkk6axwbcp3901431bixdijq7i-watchexec-1.20.6-vendor.tar.gz' disappeared, removing from database...
path '/nix/store/ap903h4dv9mxx8nkhdjk8spp8855va5h-nixexprs.tar.xz' disappeared, but it still has valid referrers!
path '/nix/store/mair6pyv37anq6qy4zyh0pnfmp93xy28-cargo-watch-8.1.2-vendor.tar.gz' disappeared, removing from database...
path '/nix/store/xkyg7nvy3ymd809mmhmhivilv9ablpy5-pandoc-2.17.1.1.tar.gz' disappeared, removing from database...
warning: not all store errors were fixed
❯ nix-build '<nixpkgs>' -A exa
this derivation will be built:
  /nix/store/cij37i59abv46pfmdmvw2f47vzmgd4ib-exa-0.10.1.drv
this path will be fetched (16.62 MiB download, 16.88 MiB unpacked):
  /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz
copying path '/nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz' from 'https://cache.nixos.org'...
building '/nix/store/cij37i59abv46pfmdmvw2f47vzmgd4ib-exa-0.10.1.drv'...
unpacking sources
unpacking source archive /nix/store/6daishg6v037xjiv9zcigkhik97vjds7-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
applying patch /nix/store/jjnb686g5yfqrwmxzzshw7v8arxp1pfb-update-cargo-lock.diff
patching file Cargo.lock
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-exa-0.10.1.drv-0/source//Cargo.lock and /private/tmp/nix-build-exa-0.10.1.drv-0/exa-0.10.1-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
updateAutotoolsGnuConfigScriptsPhase
configuring
building
Executing cargoBuildHook
++ env CC_aarch64-apple-darwin=/nix/store/48py6zrawzim9ghrnkqwm36jl4j1l23x-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/48py6zrawzim9ghrnkqwm36jl4j1l23x-clang-wrapper-11.1.0/bin/c++ CC_aarch64-apple-darwin=/nix/store/48py6zrawzim9ghrnkqwm36jl4j1l23x-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/48py6zrawzim9ghrnkqwm36jl4j1l23x-clang-wrapper-11.1.0/bin/c++ cargo build -j 8 --target aarch64-apple-darwin --frozen --release --no-default-features --features=git
   Compiling libc v0.2.93
   Compiling pkg-config v0.3.19
   Compiling tinyvec_macros v0.1.0
   Compiling matches v0.1.8
   Compiling log v0.4.14
   Compiling unicode-width v0.1.8
   Compiling percent-encoding v2.1.0
   Compiling bitflags v1.2.1
   Compiling cfg-if v1.0.0
   Compiling byteorder v1.4.3
   Compiling number_prefix v0.4.0
   Compiling glob v0.3.0
   Compiling natord v1.0.9
   Compiling lazy_static v1.4.0
   Compiling ansi_term v0.12.1
   Compiling scoped_threadpool v0.1.9
   Compiling tinyvec v1.2.0
   Compiling unicode-bidi v0.3.5
   Compiling pad v0.1.6
   Compiling term_grid v0.1.7
   Compiling form_urlencoded v1.0.1
   Compiling unicode-normalization v0.1.17
   Compiling locale v0.2.2
   Compiling num_cpus v1.13.0
   Compiling users v0.11.0
   Compiling term_size v0.3.2
   Compiling datetime v0.5.2
   Compiling jobserver v0.1.21
   Compiling cc v1.0.67
   Compiling zoneinfo_compiled v0.5.1
   Compiling idna v0.2.2
   Compiling url v2.2.1
   Compiling exa v0.10.1 (/private/tmp/nix-build-exa-0.10.1.drv-0/source)
   Compiling libz-sys v1.1.2
   Compiling libgit2-sys v0.12.18+1.1.0
   Compiling git2 v0.13.17
    Finished release [optimized] target(s) in 14.20s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
installing
Executing cargoInstallHook
Finished cargoInstallHook
post-installation fixup
strip is /nix/store/48py6zrawzim9ghrnkqwm36jl4j1l23x-clang-wrapper-11.1.0/bin/strip
stripping (with command strip and flags -S) in  /nix/store/8m4hx3v5fmf5mrzxf7akawnnh4xs8fw1-exa-0.10.1/bin
patching script interpreter paths in /nix/store/8m4hx3v5fmf5mrzxf7akawnnh4xs8fw1-exa-0.10.1
gzipping man pages under /nix/store/fm8nfxxr8b357f3pc4fgvsz0m84kfjva-exa-0.10.1-man/share/man/
strip is /nix/store/48py6zrawzim9ghrnkqwm36jl4j1l23x-clang-wrapper-11.1.0/bin/strip
patching script interpreter paths in /nix/store/fm8nfxxr8b357f3pc4fgvsz0m84kfjva-exa-0.10.1-man
/nix/store/8m4hx3v5fmf5mrzxf7akawnnh4xs8fw1-exa-0.10.1
```
Thank you for the help.
