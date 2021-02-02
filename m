From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Tue, 02 Feb 2021 18:43:51 +0000
Message-ID: <110813.c771880744@nixpkgs.nixlore.dev>
In-Reply-To: <110813@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#issuecomment-771880744
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've ran `nixpkgs-review pr 110813 --eval local` (and waited :D)

There seems to be few problems still.

1. elmPackages (maintained by me btw) fails to build due to breaking changes in upstream
    - `/nix/store/gasb9j1ksfv21bv6y586lv9nljdyqz1m-node_elm-test-0.19.1-revision6.drv` fails on `patchBinwrap` (elm specific thing we do) due to breaking change upstream
    - `/nix/store/dlkl5yiam0cdg7ij5m8jl7zg6y0zhh7y-node_elm-review-2.4.0.drv` fails due to the same reason
    - `/nix/store/xs9jn1hvqd62s2k5sw58lpgvwy66gm7z-node_create-elm-app-5.22.0.drv` also fails for the same reason
1. matrix-appservice-slack fails during `npm run build`
1. vscode-lldb fails because of dependency build failing - likely unrelated
1. sage failed due to segfault in tests
```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/110813/head:refs/nixpkgs-review/1
$ git worktree add /home/marek/.cache/nixpkgs-review/pr-110813-2/nixpkgs fab6fcdceb2560a4ab943830a2b1632458c7a6ff
Preparing worktree (detached HEAD fab6fcdceb2)
Updating files: 100% (24290/24290), done.
HEAD is now at fab6fcdceb2 sbt-extras: 2020-12-26 → 2021-02-01
$ nix-env -f /home/marek/.cache/nixpkgs-review/pr-110813-2/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 8ba7dfad5cbd230f077e3205e572bacbe236c6ba
Removing pkgs/applications/networking/cluster/spacegun/package.json
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/marek/.cache/nixpkgs-review/pr-110813-2/nixpkgs -qaP --xml --out-path --show-trace --meta
136 packages updated:
airfield bat-extras-prettybat bitwarden-cli emojione EPGStation etcher imgbrd-grabber iosevka ldgallery lumo nixui node_base16-builder node_castnow node_create-cycle-app elmPackages.create-elm-app (5.21.0 → 5.22.0) node_cryptpad node_dat node_elm-analyse node_elm-coverage elmPackages.elm-doc-preview (5.0.3 → 5.0.5) node_elm-live node_elm-optimize-level elmPackages.elm-review (2.3.3 → 2.4.0) elmPackages.elm-test (0.19.1-revision4 → 0.19.1-revision6) node_elm-upgrade node_elm-verify-examples node_elm-xref node_fast-cli flood (4.3.1 → 4.4.0) node_fx node_gtop node_hueadm node_imapnotify node_joplin lessc (4.1.0 → 4.1.1) node_mastodon-bot node_matrix-appservice-slack node_mirakurun n8n (0.96.0 → 0.105.0) netlify-cli (3.4.3 → 3.4.6) newman (5.2.1 → 5.2.2) pm2 (4.5.1 → 4.5.4) node_postcss-cli node_pscid node_pulp node_purescript-psa redoc-cli (0.10.2 → 0.10.3) node_shout node_sloc node_spacegun node_thelounge node_triton node_whitebophir node_wring node_yaml-language-server node__at_antora_slash_cli elmPackages.elm-language-server (1.13.2 → 2.0.2) node__at_google_slash_clasp node__at_webassemblyjs_slash_cli node__at_webassemblyjs_slash_repl node__at_webassemblyjs_slash_wasm-strip node__at_webassemblyjs_slash_wasm-text-gen node__at_webassemblyjs_slash_wast-refmt parity-ui python3.7-batchspawner python3.7-dockerspawner python3.7-jupyterhub python3.7-jupyterhub-ldapauthenticator python3.7-jupyterhub-systemdspawner python3.7-jupyterhub-tmpauthenticator python3.7-oauthenticator python3.8-batchspawner python3.8-dockerspawner python3.8-jupyterhub python3.8-jupyterhub-ldapauthenticator python3.8-jupyterhub-systemdspawner python3.8-jupyterhub-tmpauthenticator python3.8-oauthenticator python3.9-batchspawner python3.9-dockerspawner python3.9-jupyterhub python3.9-jupyterhub-ldapauthenticator python3.9-jupyterhub-systemdspawner python3.9-jupyterhub-tmpauthenticator python3.9-oauthenticator remarkjs ripcord sage sage sage slack slack styx teleprompter twemoji-color-font uchiwa vimplugin-coc-css vimplugin-coc-diagnostic vimplugin-coc-emmet vimplugin-coc-eslint vimplugin-coc-git vimplugin-coc-go vimplugin-coc-highlight vimplugin-coc-html vimplugin-coc-imselect vimplugin-coc-java vimplugin-coc-jest vimplugin-coc-json vimplugin-coc-lists vimplugin-coc-markdownlint vimplugin-coc-metals vimplugin-coc-pairs vimplugin-coc-prettier vimplugin-coc-python vimplugin-coc-r-lsp vimplugin-coc-rls vimPlugins.coc-rust-analyzer (0.30.0 → 0.31.0) vimplugin-coc-smartf vimplugin-coc-snippets vimplugin-coc-solargraph vimplugin-coc-stylelint vimplugin-coc-tabnine vimplugin-coc-tslint vimplugin-coc-tslint-plugin vimplugin-coc-tsserver vimplugin-coc-vetur vimplugin-coc-vimlsp vimplugin-coc-vimtex vimplugin-coc-wxml vimplugin-coc-yaml vimplugin-coc-yank vimplugin-YouCompleteMe vscode-extension-MS-python-vscode-pylance vscode-extension-rust-analyzer-unstable vscode-extension-vscode-lldb ycmd

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/marek/.cache/nixpkgs-review/pr-110813-2/build.nix
builder for '/nix/store/gasb9j1ksfv21bv6y586lv9nljdyqz1m-node_elm-test-0.19.1-revision6.drv' failed with exit code 1; last 10 log lines:
  npm WARN optional SKIPPING OPTIONAL DEPENDENCY: xml2js@0.4.23 (node_modules/xml2js):
  npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/xml2js failed: cache mode is 'only-if-cached' but no cached response available.
  
  up to date in 0.844s
  
  5 packages are looking for funding
    run `npm fund` for details
  
  linking elmi-to-json
  ln: failed to create symbolic link 'node_modules/elmi-to-json/bin/elmi-to-json': No such file or directory
builder for '/nix/store/dlkl5yiam0cdg7ij5m8jl7zg6y0zhh7y-node_elm-review-2.4.0.drv' failed with exit code 1; last 10 log lines:
  npm WARN optional SKIPPING OPTIONAL DEPENDENCY: xo@^0.33.0 (node_modules/xo):
  npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/xo failed: cache mode is 'only-if-cached' but no cached response available.
  
  up to date in 1.609s
  
  17 packages are looking for funding
    run `npm fund` for details
  
  linking elm-json
  ln: failed to create symbolic link 'node_modules/elm-json/bin/elm-json': No such file or directory
builder for '/nix/store/qi2dc7n8345dzr4xpa1izarirsnjhinw-node_matrix-appservice-slack-1.4.0.drv' failed with exit code 2; last 10 log lines:
  npm ERR! errno 2
  npm ERR! matrix-appservice-slack@1.4.0 prepare: `npm run build`
  npm ERR! Exit status 2
  npm ERR! 
  npm ERR! Failed at the matrix-appservice-slack@1.4.0 prepare script.
  npm ERR! This is probably not a problem with npm. There is likely additional logging output above.
  
  npm ERR! A complete log of this run can be found in:
  npm ERR!     /build/.npm/_logs/2021-02-02T17_01_14_195Z-debug.log
  
builder for '/nix/store/xs9jn1hvqd62s2k5sw58lpgvwy66gm7z-node_create-elm-app-5.22.0.drv' failed with exit code 1; last 10 log lines:
  npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/unexpected failed: cache mode is 'only-if-cached' but no cached response available.
  npm WARN autoprefixer@10.1.0 requires a peer of postcss@^8.1.0 but none is installed. You must install peer dependencies yourself.
  
  up to date in 12.872s
  
  61 packages are looking for funding
    run `npm fund` for details
  
  linking elmi-to-json
  ln: failed to create symbolic link 'node_modules/elmi-to-json/bin/elmi-to-json': No such file or directory
builder for '/nix/store/nz24mhs18vadzw1q6ljzvxxhcd3lmhmi-vscode-lldb-adapter-1.5.3.drv' failed with exit code 101; last 10 log lines:
  For more information about this error, try `rustc --explain E0277`.
  The following warnings were emitted during compilation:
  
  warning: Could not find CMakeCache.txt
  
  error: could not compile `lldb`
  
  To learn more, run the command again with --verbose.
  warning: build failed, waiting for other jobs to finish...
  error: build failed
cannot build derivation '/nix/store/wlfk2q8q2l9kb56dyf955ygjbsckgmfh-vscode-lldb-1.5.3-vsix.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x9wyv5bvg01zzybz8wfwpl5plx11pvx0-vscode-extension-vscode-lldb.drv': 1 dependencies couldn't be built
builder for '/nix/store/xm4x8gx5nzisig0ablf1a17hz7gka9p7-sage-tests-9.2.drv' failed with exit code 17; last 10 log lines:
  ----------------------------------------------------------------------t
  sage -t --long --random-seed=0 /nix/store/kc7cf6p4z8qm7hppw40kazlwyv54p2fr-sage-src-9.2/src/sage/interfaces/singular.py  # Killed due to segmentation fault
  sage -t --long --random-seed=0 /nix/store/kc7cf6p4z8qm7hppw40kazlwyv54p2fr-sage-src-9.2/src/sage/plot/plot3d/base.pyx  # 11 doctests failed
  sage -t --long --random-seed=0 /nix/store/kc7cf6p4z8qm7hppw40kazlwyv54p2fr-sage-src-9.2/src/sage/plot/animate.py  # 2 doctests failed
  sage -t --long --random-seed=0 /nix/store/kc7cf6p4z8qm7hppw40kazlwyv54p2fr-sage-src-9.2/src/sage/repl/rich_output/backend_ipython.py  # 1 doctest failed
  sage -t --long --random-seed=0 /nix/store/kc7cf6p4z8qm7hppw40kazlwyv54p2fr-sage-src-9.2/src/sage/repl/rich_output/display_manager.py  # 1 doctest failed
  ----------------------------------------------------------------------
  Total time for all tests: 2026.6 seconds
      cpu time: 17888.5 seconds
      cumulative wall time: 25844.6 seconds
cannot build derivation '/nix/store/nw6afad4d7nhwhrxrs4r23dwsm5h40p8-sage-9.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x8079n1y6b9awabwiqafqirfaqkv879s-sage-9.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m7mxch2vyklbiz5nxyfa7744pby97cwz-env.drv': 7 dependencies couldn't be built
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------- nix
build of '/nix/store/m7mxch2vyklbiz5nxyfa7744pby97cwz-env.drv' failed

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/110813

3 packages marked as broken and skipped:
dat remarkjs vimPlugins.coc-imselect

7 packages failed to build:
elmPackages.create-elm-app elmPackages.elm-review elmPackages.elm-test matrix-appservice-slack sage sageWithDoc vscode-extensions.vadimcn.vscode-lldb

124 packages built:
airfield antora base16-builder bat-extras.prettybat bitwarden-cli castnow create-cycle-app cryptpad elmPackages.elm-analyse elmPackages.elm-coverage elmPackages.elm-doc-preview elmPackages.elm-language-server elmPackages.elm-live elmPackages.elm-optimize-level-2 elmPackages.elm-upgrade elmPackages.elm-verify-examples elmPackages.elm-xref emojione epgstation etcher fast-cli flood fx google-clasp gtop hueadm imapnotify imgbrd-grabber iosevka joplin ldgallery lessc lumo mastodon-bot mirakurun n8n netlify-cli newman nixui parity-ui pm2 postcss-cli pscid pulp purescript-psa python37Packages.batchspawner python37Packages.dockerspawner python37Packages.jupyterhub python37Packages.jupyterhub-ldapauthenticator python37Packages.jupyterhub-systemdspawner python37Packages.jupyterhub-tmpauthenticator python37Packages.oauthenticator python38Packages.batchspawner python38Packages.dockerspawner python38Packages.jupyterhub python38Packages.jupyterhub-ldapauthenticator python38Packages.jupyterhub-systemdspawner python38Packages.jupyterhub-tmpauthenticator python38Packages.oauthenticator python39Packages.batchspawner python39Packages.dockerspawner python39Packages.jupyterhub python39Packages.jupyterhub-ldapauthenticator python39Packages.jupyterhub-systemdspawner python39Packages.jupyterhub-tmpauthenticator python39Packages.oauthenticator redoc-cli ripcord shout slack sloc spacegun styx teleprompter thelounge triton twemoji-color-font uchiwa vimPlugins.YouCompleteMe vimPlugins.coc-css vimPlugins.coc-diagnostic vimPlugins.coc-emmet vimPlugins.coc-eslint vimPlugins.coc-git vimPlugins.coc-go vimPlugins.coc-highlight vimPlugins.coc-html vimPlugins.coc-java vimPlugins.coc-jest vimPlugins.coc-json vimPlugins.coc-lists vimPlugins.coc-markdownlint vimPlugins.coc-metals vimPlugins.coc-pairs vimPlugins.coc-prettier vimPlugins.coc-python vimPlugins.coc-r-lsp vimPlugins.coc-rls vimPlugins.coc-rust-analyzer vimPlugins.coc-smartf vimPlugins.coc-snippets vimPlugins.coc-solargraph vimPlugins.coc-stylelint vimPlugins.coc-tabnine vimPlugins.coc-tslint vimPlugins.coc-tslint-plugin vimPlugins.coc-tsserver vimPlugins.coc-vetur vimPlugins.coc-vimlsp vimPlugins.coc-vimtex vimPlugins.coc-wxml vimPlugins.coc-yaml vimPlugins.coc-yank vscode-extensions.matklad.rust-analyzer vscode-extensions.ms-python.vscode-pylance wasm-strip wasm-text-gen wast-refmt webassemblyjs-cli webassemblyjs-repl whitebophir wring yaml-language-server ycmd

error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------- nix
build log of '/nix/store/9rggvly206hpc9b9k4h3qp0xj18lfl7k-lumo-1.10.1.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------- nix
build log of '/nix/store/nw6afad4d7nhwhrxrs4r23dwsm5h40p8-sage-9.2.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------- nix
build log of '/nix/store/x8079n1y6b9awabwiqafqirfaqkv879s-sage-9.2.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------- nix
build log of '/nix/store/x9wyv5bvg01zzybz8wfwpl5plx11pvx0-vscode-extension-vscode-lldb.drv' is not available
$ nix-shell /home/marek/.cache/nixpkgs-review/pr-110813-2/shell.nix
these 4 paths will be fetched (0.51 MiB download, 2.47 MiB unpacked):
  /nix/store/7j4fadgmhydwa3k89zddqmk5sh8swfwz-bash-interactive-4.4-p23-man
  /nix/store/bgn5j1x94ynfs3kpi0wdhzd9xi45c8ab-bash-interactive-4.4-p23-info
  /nix/store/dx9ghdnwi1bpxjc250rkhpzzfs6y1nix-bash-interactive-4.4-p23-doc
  /nix/store/wa5xkjha3zxiqljnb2mp1ym9z4w07djp-bash-interactive-4.4-p23-dev
copying path '/nix/store/dx9ghdnwi1bpxjc250rkhpzzfs6y1nix-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/bgn5j1x94ynfs3kpi0wdhzd9xi45c8ab-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/7j4fadgmhydwa3k89zddqmk5sh8swfwz-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/wa5xkjha3zxiqljnb2mp1ym9z4w07djp-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
```
For **elmPackages** I'm aware of the breaking changes in upstream from https://github.com/NixOS/nixpkgs/pull/110845. I would suggest to **reset/revert the changes** - I'll take care of them in separate PR. I also need to sync with upstreams on a few things.

I'm not sure about the rest though. Let me know if I could help you with this further.
