From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpuid: 0.5.1 -> 0.6.0
Date: Mon, 10 Oct 2022 08:09:28 +0000
Message-ID: <195312.c1272935578@nixpkgs.nixlore.dev>
In-Reply-To: <195312@nixpkgs.nixlore.dev>
References: <195312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195312#issuecomment-1272935578
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 195312` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package failed to build:

- crystal2nix

  93 packages built:

- appvm
- bundix
- cabal2nix
- cached-nix-shell
- cachix
- clickhouse
- colmena
- comma
- common-updater-scripts
- cpu-x
- crate2nix
- dep2nix
- dydisnix
- fusionInventory
- gnome.gnome-packagekit
- gnome.gnome-software
- simple-scan (gnome.simple-scan)
- go2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.nix-serve-ng
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- hci
- hercules-ci-agent
- hydra_unstable
- libcpuid
- libnixxml
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.packagekit-qt (libsForQt515.packagekit-qt ,plasma5Packages.packagekit-qt)
- libsForQt512.packagekit-qt
- libsForQt514.packagekit-qt
- libsForQt5_openssl_1_1.discover
- libsForQt5_openssl_1_1.packagekit-qt
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nil
- nix (nixVersions.nix_2_11 ,nixVersions.stable ,nixVersions.unstable)
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
- nix-eval-jobs
- nix-index
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-docker
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-serve
- nix-simple-deploy
- nix-template
- nix-update
- nix-update-source
- nixStatic
- nixVersions.nix_2_10
- nixVersions.nix_2_7
- nixVersions.nix_2_8
- nixVersions.nix_2_9
- nixos-generators
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- node2nix
- npins
- nuget-to-nix
- nvfetcher
- packagekit
- pantheon.appcenter
- pantheon.elementary-onboarding
- prefetch-yarn-deps
- python310Packages.nix-kernel
- python39Packages.nix-kernel
- rnix-lsp
- system-config-printer
- terranix
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.testers.nixosTest-example
- update-nix-fetchgit
- update-python-libraries
- vulnix
- wp4nix
- yarn2nix

The crystal2nix error is likely unrelated, since libcpuid is not what it's trying to link here:
```
Error: execution of command failed with code: 1: `gcc "${@}" -o /homeless-shelter/.cache/crystal/build-source-lib-version_from_shard-src-extract_version.cr/macro_run  -rdynamic -L/nix/store/shgwxldf8rgfqh0rahafrhpwzpqzaw8m-boehm-gc-8.2.2/lib -L/nix/store/6r6458f2iy0myriml7ih7ly32rqs8vff-libatomic_ops-7.6.14/lib -L/nix/store/1q40xxdv1bbsmf63gwivdkfbvaypfl5h-pcre-8.45/lib -L/nix/store/n3j01dcz14cgdic6cnpz29i4g216v484-libevent-2.1.12/lib -L/nix/store/hb28dsb9dc6c10091c2iw3b7m29xrfvg-libyaml-0.2.5/lib -L/nix/store/7pjbsjdpycjn62326663p1qi8d4jk92n-zlib-1.2.12/lib -L/nix/store/d2j68cj02lrdvdkqpld1k78mjfc1l12c-libxml2-2.10.0/lib -L/nix/store/sxccd6nic47zmbnb9hfmmai7bhzzycxl-openssl-3.0.5/lib -lyaml -lpcre -lm -lgc -lpthread -levent -lrt -ldl`
```
