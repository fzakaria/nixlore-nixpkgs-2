From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCrate: rewrite in terms of fetchzip
Date: Mon, 05 Dec 2022 23:06:04 +0000
Message-ID: <199371.c1338303938@nixpkgs.nixlore.dev>
In-Reply-To: <199371@nixpkgs.nixlore.dev>
References: <199371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199371#issuecomment-1338303938
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did the following to confirm no hash mismatches
```nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87376adb55f..fc737af02a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -913,7 +913,7 @@ with pkgs;
       tests = pkgs.tests.fetchzip;
     };
 
-  fetchCrate = callPackage ../build-support/rust/fetchcrate.nix { };
+  fetchCrate = X: testers.invalidateFetcherByDrvHash (callPackage ../build-support/rust/fetchcrate.nix { }) X;
 
   fetchFromGitea = callPackage ../build-support/fetchgitea { };
```
then commited it to not have a dirty tree to use the eval cache

`rg "fetchCrate" --files-with-matches | xargs dirname | xargs basename --multiple | uniq > attrlist`
then removed and edited some items from attrlist
then ran
`buildlist=() && for l in $(cat ./attrlist); do buildlist+=(".#$l.src"); done; nix build --impure $buildlist`

here's the buildlist
```
wyvern
dwfv
pijul
termusic
spotify-tui
sniffnet
tuifeed
sigi
zine
leetcode-cli
lscolors
toipe
globe-cli
process-viewer
oxker
openpgp-card-tools
bao
sheesy-cli
sandboxfs
rustscan
b3sum
rbw
apkeep
vimv-rs
eva
ripdrag
asciinema-scenario
mandown
faketty
writedisk
gh-cal
license-generator
lemmeknow
melody
broot
bottom-rs
star-history
proximity-sort
skim
hyperfine
xq
sheldon
pipe-rename
hacksaw
inputplug
vopono
httplz
oxipng
svg2pdf
textplots
svgbob
rav1e
mdbook-katex
runiq
mdbook-pdf
teip
huniq
rust-petname
scraper
frawk
fst
rure
doh-proxy-rust
microbin
hvm
kind2
svdtools
elf2uf2-rs
refinery-cli
protoc-gen-rust
toml2nix
perseus-cli
wizer
slint-lsp
twiggy
uniffi-bindgen
diesel-cli
spr
fac
wasm-bindgen-cli
the-way
dprint
rsass
taplo
toml2json
cargo-update
dioxus-cli
cauwugo
cargo-apk
cargo-deps
cargo-unused-features
cargo-c
cargo-wasi
devserver
cargo-public-api
cargo-hf2
cargo-outdated
cargo-modules
cargo-pgx
cargo-hakari
cargo-license
cargo-workspaces
duckscript
panamax
rust-audit-info
cargo-audit
cargo-lock
cargo-depgraph
cargo-tally
svd2rust
typeshare
cargo-make
cargo-binutils
probe-run
probe-rs-cli
cargo-hack
cargo-ui
cargo-supply-chain
inferno
graphql-client
```

there were no hash mismatches
