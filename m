From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lemmy-ui fails to build
Date: Sun, 16 Jan 2022 15:07:49 +0000
Message-ID: <153794.c1013892818@nixpkgs.nixlore.dev>
In-Reply-To: <153794@nixpkgs.nixlore.dev>
References: <153794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153794#issuecomment-1013892818
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, didn't have internet at my new place until recently.

A new version of lemmy has been released since then, 0.15.1.
Running the update script updates it and the shas as we'd expect, see a commit of that here: https://github.com/billewanick/nixpkgs/commit/137f13c42378abcb222e0203c89a6b3f9588dc58

This fixes lemmy-ui not building, but frustratingly starts breaking lemmy-server
```
❯ ./pkgs/servers/web-apps/lemmy/update.sh
| command sub 197813
  > 197813 pipeline
    | 197813 part 197814
      . 197814 exec dirname './pkgs/servers/web-apps/lemmy/update.sh'
    . 197813 exec xargs realpath
; process 197813: status 0
| command sub 197816
  > 197816 pipeline
    | 197816 part 197817
    . 197816 exec jq -r .tag_name
      . 197817 exec curl -q 'https://api.github.com/repos/LemmyNet/lemmy/releases/latest'
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2201  100  2201    0     0   6748      0 --:--:-- --:--:-- --:--:--  6751
; process 197816: status 0
| command sub 197819
  . 197819 builtin echo 0.15.1
; process 197819: status 0
| command sub 197820
  . 197820 exec jq -r .version '/workspace/nixpkgs/pkgs/servers/web-apps/lemmy/pin.json'
; process 197820: status 0
| command sub 197821
  . 197821 exec curl -qf 'https://raw.githubusercontent.com/LemmyNet/lemmy-ui/0.15.1/package.json'
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3585  100  3585    0     0  13852      0 --:--:-- --:--:-- --:--:-- 13841
; process 197821: status 0
. builtin echo '{\n  "name": "lemmy-ui",\n  "description": "An isomorphic UI for lemmy",\n  "version": "0.15.1",\n  "author": "Dessalines <tyhou13@gmx.com>",\n  "license": "AGPL-3.0",\n  "scripts": {\n    "build:dev": "webpack --mode=development",\n    "build:prod": "webpack --mode=production",\n    "clean": "yarn run rimraf dist",\n    "dev": "yarn start",\n    "lint": "node generate_translations.js && tsc --noEmit && eslint --report-unused-disable-directives --ext .js,.ts,.tsx src",\n    "prebuild:dev": "yarn clean && node generate_translations.js",\n    "prebuild:prod": "yarn clean && node generate_translations.js",\n    "prepare": "husky install",\n    "start": "yarn build:dev --watch"\n  },\n  "repository": "https://github.com/LemmyNet/lemmy-ui",\n  "dependencies": {\n    "@typescript-eslint/parser": "^5.6.0",\n    "autosize": "^5.0.1",\n    "check-password-strength": "^2.0.3",\n    "choices.js": "^10.0.0",\n    "classnames": "^2.3.1",\n    "emoji-short-name": "^1.0.0",\n    "express": "~4.17.1",\n    "i18next": "^21.5.4",\n    "inferno": "^7.4.11",\n    "inferno-create-element": "^7.4.11",\n    "inferno-helmet": "^5.2.1",\n    "inferno-hydrate": "^7.4.11",\n    "inferno-i18next-dess": "^0.0.1",\n    "inferno-router": "^7.4.11",\n    "inferno-server": "^7.4.11",\n    "isomorphic-cookie": "^1.2.4",\n    "jwt-decode": "^3.1.2",\n    "markdown-it": "^12.1.0",\n    "markdown-it-container": "^3.0.0",\n    "markdown-it-html5-embed": "^1.0.0",\n    "markdown-it-sub": "^1.0.0",\n    "markdown-it-sup": "^1.0.0",\n    "moment": "^2.29.1",\n    "register-service-worker": "^1.7.2",\n    "rxjs": "^7.4.0",\n    "sass": "^1.47.0",\n    "serialize-javascript": "^6.0.0",\n    "tippy.js": "^6.3.7",\n    "toastify-js": "^1.11.2",\n    "tributejs": "^5.1.3",\n    "websocket-ts": "^1.1.1"\n  },\n  "devDependencies": {\n    "@babel/core": "^7.16.0",\n    "@babel/plugin-transform-runtime": "^7.16.4",\n    "@babel/plugin-transform-typescript": "^7.16.1",\n    "@babel/preset-env": "7.16.8",\n    "@babel/preset-typescript": "^7.16.0",\n    "@babel/runtime": "^7.16.3",\n    "@types/autosize": "^4.0.0",\n    "@types/express": "^4.17.13",\n    "@types/node": "^17.0.8",\n    "@types/node-fetch": "^2.5.11",\n    "@types/serialize-javascript": "^5.0.1",\n    "@typescript-eslint/eslint-plugin": "^5.6.0",\n    "babel-loader": "^8.2.3",\n    "babel-plugin-inferno": "^6.3.0",\n    "bootstrap": "^5.1.3",\n    "bootswatch": "^5.1.3",\n    "clean-webpack-plugin": "^4.0.0",\n    "copy-webpack-plugin": "^10.0.0",\n    "css-loader": "^6.5.1",\n    "eslint": "^8.4.0",\n    "eslint-plugin-prettier": "^4.0.0",\n    "husky": "^7.0.4",\n    "import-sort-style-module": "^6.0.0",\n    "iso-639-1": "^2.1.10",\n    "lemmy-js-client": "0.15.0",\n    "lint-staged": "^12.1.2",\n    "mini-css-extract-plugin": "^2.4.5",\n    "node-fetch": "^2.6.1",\n    "prettier": "^2.5.1",\n    "prettier-plugin-import-sort": "^0.0.7",\n    "prettier-plugin-organize-imports": "^2.3.4",\n    "prettier-plugin-packagejson": "^2.2.15",\n    "rimraf": "^3.0.2",\n    "run-node-webpack-plugin": "^1.3.0",\n    "sass-loader": "^12.3.0",\n    "sortpack": "^2.2.0",\n    "style-loader": "^3.3.1",\n    "terser": "^5.10.0",\n    "typescript": "^4.5.2",\n    "webpack": "5.66.0",\n    "webpack-cli": "^4.9.1",\n    "webpack-dev-server": "4.7.3",\n    "webpack-node-externals": "^3.0.0"\n  },\n  "engines": {\n    "node": ">=8.9.0"\n  },\n  "engineStrict": true,\n  "lint-staged": {\n    "*.{ts,tsx,js}": [\n      "prettier --write",\n      "eslint --fix"\n    ],\n    "package.json": [\n      "sortpack"\n    ]\n  },\n  "importSort": {\n    ".js, .jsx, .ts, .tsx": {\n      "style": "module",\n      "parser": "typescript"\n    }\n  }\n}'
| command sub 197823
  . 197823 exec nix-prefetch-github LemmyNet lemmy --rev 0.15.1

this derivation will be built:
  /nix/store/r2n0db7px17fxh2qc559rvgf7sg2la5k-source.drv
building '/nix/store/r2n0db7px17fxh2qc559rvgf7sg2la5k-source.drv'...
exporting https://github.com/LemmyNet/lemmy.git (rev f53902ecff3f8267dd3b39d252bee2bf4cf16f9e) into /nix/store/sjmd6h045cp416pmfbxr1idsidcd7bl0-source
Initialized empty Git repository in /nix/store/sjmd6h045cp416pmfbxr1idsidcd7bl0-source/.git/
remote: Enumerating objects: 801, done.
remote: Counting objects: 100% (801/801), done.
remote: Compressing objects: 100% (681/681), done.
remote: Total 801 (delta 163), reused 429 (delta 86), pack-reused 0
Receiving objects: 100% (801/801), 523.49 KiB | 3.27 MiB/s, done.
Resolving deltas: 100% (163/163), done.
From https://github.com/LemmyNet/lemmy
 * tag               0.15.1     -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
error: hash mismatch in fixed-output derivation '/nix/store/r2n0db7px17fxh2qc559rvgf7sg2la5k-source.drv':
         specified: sha256-u42evoAl/P3/Ad6lcXgS1+dd2fcBwEqu4gNU/OjxlPg=
            got:    sha256-HHr9mG0AuI/86+EjODE/GT9lhl5DeNkzQ4k077b7ICU=

/nix/store/f6270k642ny7f6wkvdga2sk307534rsb-source

; process 197823: status 0
| command sub 199780
  > 199780 pipeline
    | 199780 part 199781
      . 199781 builtin echo '{\n    "owner": "LemmyNet",\n    "repo": "lemmy",\n    "rev": "f53902ecff3f8267dd3b39d252bee2bf4cf16f9e",\n    "sha256": "HHr9mG0AuI/86+EjODE/GT9lhl5DeNkzQ4k077b7ICU=",\n    "fetchSubmodules": true\n}'
    . 199780 exec jq -r .sha256
; process 199780: status 0
| command sub 199782
  . 199782 exec nix-prefetch-github LemmyNet lemmy-ui --rev 0.15.1

this derivation will be built:
  /nix/store/lr41qszgd49vm1yz7f6f4bxvdz5xivpk-source.drv
building '/nix/store/lr41qszgd49vm1yz7f6f4bxvdz5xivpk-source.drv'...
exporting https://github.com/LemmyNet/lemmy-ui.git (rev cd338b081b3c07b1182f1e42098b74d88856e5a1) into /nix/store/sjmd6h045cp416pmfbxr1idsidcd7bl0-source
Initialized empty Git repository in /nix/store/sjmd6h045cp416pmfbxr1idsidcd7bl0-source/.git/
remote: Enumerating objects: 151, done.
remote: Counting objects: 100% (151/151), done.
remote: Compressing objects: 100% (135/135), done.
remote: Total 151 (delta 33), reused 55 (delta 10), pack-reused 0
Receiving objects: 100% (151/151), 526.55 KiB | 2.97 MiB/s, done.
Resolving deltas: 100% (33/33), done.
From https://github.com/LemmyNet/lemmy-ui
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Submodule 'lemmy-translations' (https://github.com/lemmynet/lemmy-translations) registered for path 'lemmy-translations'
Initialized empty Git repository in /nix/store/sjmd6h045cp416pmfbxr1idsidcd7bl0-source/lemmy-translations/.git/
remote: Enumerating objects: 54, done.
remote: Counting objects: 100% (54/54), done.
remote: Compressing objects: 100% (53/53), done.
Unpacking objects: 100% (54/54), 196.51 KiB | 1.85 MiB/s, done.
remote: Total 54 (delta 0), reused 13 (delta 0), pack-reused 0
From https://github.com/lemmynet/lemmy-translations
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
error: hash mismatch in fixed-output derivation '/nix/store/lr41qszgd49vm1yz7f6f4bxvdz5xivpk-source.drv':
         specified: sha256-u42evoAl/P3/Ad6lcXgS1+dd2fcBwEqu4gNU/OjxlPg=
            got:    sha256-Al6Q1xXkjqIb2v2S4JbmlQAAFCKwzkAW924uolC0tu8=

/nix/store/bmr8cpw9h1z1lg8m30y55yrfwq30z9sd-source

; process 199782: status 0
| command sub 201825
  > 201825 pipeline
    | 201825 part 201826
      . 201826 builtin echo '{\n    "owner": "LemmyNet",\n    "repo": "lemmy-ui",\n    "rev": "cd338b081b3c07b1182f1e42098b74d88856e5a1",\n    "sha256": "Al6Q1xXkjqIb2v2S4JbmlQAAFCKwzkAW924uolC0tu8=",\n    "fetchSubmodules": true\n}'
    . 201825 exec jq -r .sha256
; process 201825: status 0
> pipeline
  | part 201827
    . 201827 exec jq '.version = "0.15.1" |       ."serverSha256" = "sha256-HHr9mG0AuI/86+EjODE/GT9lhl5DeNkzQ4k077b7ICU=" |       ."uiSha256" = "sha256-Al6Q1xXkjqIb2v2S4JbmlQAAFCKwzkAW924uolC0tu8=" |       ."serverCargoSha256" = "" |       ."uiYarnDepsSha256" = ""' '/workspace/nixpkgs/pkgs/servers/web-apps/lemmy/pin.json'
  | command 201828: sponge '/workspace/nixpkgs/pkgs/servers/web-apps/lemmy/pin.json'
  ; process 201827: status 0
  ; process 201828: status 0
< pipeline
| command sub 201829
  > 201829 pipeline
    | 201829 part 201830
    | 201829 part 201831
      . 201831 exec tail -n 2
    | 201829 part 201832
      . 201832 exec head -n 1
    . 201829 exec sd '\\s+got:\\s+' ''
; process 201829: status 0
| command sub 203055
  > 203055 pipeline
    | 203055 part 203056
    | 203055 part 203057
      . 203057 exec tail -n 2
    | 203055 part 203058
      . 203058 exec head -n 1
    . 203055 exec sd '\\s+got:\\s+' ''
; process 203055: status 0
> pipeline
  | part 204777
    . 204777 exec jq '."serverCargoSha256" = "sha256-ErMNsyHfBiYZA4gjaxPHO+fQseUVIKy/928oGqw+Adg=" |       ."uiYarnDepsSha256" = "sha256-Zadp74ZHmbxCHxpDAYOa6Ot2kWujIj8ZzrSaIEsYgMY="' '/workspace/nixpkgs/pkgs/servers/web-apps/lemmy/pin.json'
  | command 204778: sponge '/workspace/nixpkgs/pkgs/servers/web-apps/lemmy/pin.json'
  ; process 204777: status 0
  ; process 204778: status 0
< pipeline
```
Lemmy-ui
```
❯ nix-build . -A lemmy-ui
/nix/store/qh3h66swnnfp46hmgqcp5gfgjaip8rg0-lemmy-ui
```
Lemmy-server
```
❯ nix-build . -A lemmy-server
this derivation will be built:
  /nix/store/v9by9zsgxid65laxgjcjpnaddhvv5zfq-lemmy-server-0.15.1.drv
building '/nix/store/v9by9zsgxid65laxgjcjpnaddhvv5zfq-lemmy-server-0.15.1.drv'...
unpacking sources
unpacking source archive /nix/store/f6270k642ny7f6wkvdga2sk307534rsb-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/wdg0wrabjc88yd05f4r8nndcb7pxj83d-lemmy-server-0.15.1-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/source//Cargo.lock and /build/lemmy-server-0.15.1-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
configuring
building
Executing cargoBuildHook
++ env CC_x86_64-unknown-linux-gnu=/nix/store/npm4g1zsj5yzygf6bq46pbi9fqhxisha-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/npm4g1zsj5yzygf6bq46pbi9fqhxisha-gcc-wrapper-10.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/npm4g1zsj5yzygf6bq46pbi9fqhxisha-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/npm4g1zsj5yzygf6bq46pbi9fqhxisha-gcc-wrapper-10.3.0/bin/c++ cargo build -j 8 --target x86_64-unknown-linux-gnu --frozen --release
   Compiling libc v0.2.111
   Compiling proc-macro2 v1.0.33
   Compiling unicode-xid v0.2.2
   Compiling syn v1.0.82
   Compiling cfg-if v1.0.0
   Compiling autocfg v1.0.1
   Compiling version_check v0.9.3
   Compiling log v0.4.14
   Compiling memchr v2.4.1
   Compiling lazy_static v1.4.0
   Compiling parking_lot_core v0.8.5
   Compiling once_cell v1.8.0
   Compiling scopeguard v1.1.0
   Compiling serde v1.0.131
   Compiling serde_derive v1.0.131
   Compiling smallvec v1.7.0
   Compiling pin-project-lite v0.2.7
   Compiling bytes v1.1.0
   Compiling futures-core v0.3.18
   Compiling itoa v0.4.8
   Compiling anyhow v1.0.51
   Compiling futures-sink v0.3.18
   Compiling futures-channel v0.3.18
   Compiling futures-task v0.3.18
   Compiling futures-util v0.3.18
   Compiling cc v1.0.72
   Compiling futures-io v0.3.18
   Compiling ppv-lite86 v0.2.15
   Compiling slab v0.4.5
   Compiling pin-utils v0.1.0
   Compiling serde_json v1.0.72
   Compiling getrandom v0.1.16
   Compiling bitflags v1.3.2
   Compiling ryu v1.0.9
   Compiling percent-encoding v2.1.0
   Compiling fnv v1.0.7
   Compiling base64 v0.13.0
   Compiling httparse v1.5.1
   Compiling httpdate v1.0.2
   Compiling regex-syntax v0.6.25
   Compiling typenum v1.14.0
   Compiling either v1.6.1
   Compiling matches v0.1.9
   Compiling tinyvec_macros v0.1.0
   Compiling pkg-config v0.3.24
   Compiling async-trait v0.1.52
   Compiling ident_case v1.0.1
   Compiling encoding_rs v0.8.30
   Compiling strsim v0.10.0
   Compiling unicode-bidi v0.3.7
   Compiling tower-service v0.3.1
   Compiling try-lock v0.2.3
   Compiling siphasher v0.3.7
   Compiling untrusted v0.7.1
   Compiling mime v0.3.16
   Compiling unicode-segmentation v1.8.0
   Compiling spin v0.5.2
   Compiling new_debug_unreachable v1.0.4
   Compiling pq-sys v0.4.6
   Compiling byteorder v1.4.3
   Compiling openssl v0.10.38
   Compiling foreign-types-shared v0.1.1
   Compiling mac v0.1.1
   Compiling crossbeam-utils v0.8.5
   Compiling native-tls v0.2.8
   Compiling precomputed-hash v0.1.1
   Compiling openssl-probe v0.1.4
   Compiling local-waker v0.1.1
   Compiling utf-8 v0.7.6
   Compiling cpufeatures v0.2.1
   Compiling paste v1.0.6
   Compiling convert_case v0.4.0
   Compiling time-macros v0.2.3
   Compiling encoding_index_tests v0.1.4
   Compiling firestorm v0.4.6
   Compiling ansi_term v0.12.1
   Compiling ipnet v2.3.1
   Compiling language-tags v0.3.2
   Compiling itoa v1.0.1
   Compiling ucd-trie v0.1.3
   Compiling minimal-lexical v0.2.1
   Compiling maplit v1.0.2
   Compiling rustversion v1.0.6
   Compiling event-listener v2.5.1
   Compiling proc-macro2 v0.4.30
   Compiling unicode-xid v0.1.0
   Compiling unchecked-index v0.2.2
   Compiling match_cfg v0.1.0
   Compiling entities v1.0.1
   Compiling typed-arena v1.7.0
   Compiling fastrand v1.5.0
   Compiling unicode_categories v0.1.1
   Compiling quoted_printable v0.4.5
   Compiling shell-words v1.0.0
   Compiling base64 v0.12.3
   Compiling opaque-debug v0.3.0
   Compiling remove_dir_all v0.5.3
   Compiling strum v0.23.0
   Compiling multimap v0.8.3
   Compiling crossbeam-epoch v0.9.5
   Compiling crc32fast v1.3.0
   Compiling rayon-core v1.9.1
   Compiling adler v1.0.2
   Compiling fixedbitset v0.4.1
   Compiling adler32 v1.2.0
   Compiling tower-layer v0.3.1
   Compiling radium v0.5.3
   Compiling fixedbitset v0.2.0
   Compiling bytemuck v1.7.2
   Compiling weezl v0.1.5
   Compiling lexical-core v0.7.6
   Compiling funty v1.1.0
   Compiling color_quant v1.1.0
   Compiling static_assertions v1.1.0
   Compiling wyz v0.2.0
   Compiling arrayvec v0.5.2
   Compiling tap v1.0.1
   Compiling bit-vec v0.6.3
   Compiling scoped_threadpool v0.1.9
   Compiling never v0.1.0
   Compiling hound v3.4.0
   Compiling humantime v2.1.0
   Compiling instant v0.1.12
   Compiling tracing-core v0.1.21
   Compiling sharded-slab v0.1.4
   Compiling lock_api v0.4.5
   Compiling ahash v0.7.6
   Compiling generic-array v0.14.4
   Compiling unicase v2.6.0
   Compiling cookie v0.16.0
   Compiling nom v7.1.0
   Compiling nom v6.1.2
   Compiling thread_local v1.1.3
   Compiling indexmap v1.7.0
   Compiling num-traits v0.2.14
   Compiling num-integer v0.1.44
   Compiling num-bigint v0.2.6
   Compiling memoffset v0.6.5
   Compiling miniz_oxide v0.4.4
   Compiling rayon v1.5.1
   Compiling num-iter v0.1.42
   Compiling num-rational v0.3.2
   Compiling bytestring v1.0.0
   Compiling http v0.2.5
   Compiling form_urlencoded v1.0.1
   Compiling tinyvec v1.5.1
   Compiling itertools v0.10.3
   Compiling phf_shared v0.8.0
   Compiling ring v0.16.20
   Compiling openssl-sys v0.9.72
   Compiling heck v0.3.3
   Compiling foreign-types v0.3.2
   Compiling futf v0.1.4
   Compiling actix-utils v3.0.0
   Compiling encoding-index-simpchinese v1.20141219.5
   Compiling encoding-index-tradchinese v1.20141219.5
   Compiling encoding-index-korean v1.20141219.5
   Compiling encoding-index-singlebyte v1.20141219.5
   Compiling encoding-index-japanese v1.20141219.5
   Compiling regex-automata v0.1.10
   Compiling pest v2.1.3
   Compiling async-mutex v1.4.0
   Compiling deflate v0.8.6
   Compiling miniz_oxide v0.3.7
   Compiling rgb v0.8.30
   Compiling gif v0.11.3
   Compiling bit-set v0.5.2
   Compiling phf v0.8.0
   Compiling unicode-normalization v0.1.19
   Compiling tendril v0.4.2
   Compiling http-body v0.4.4
   Compiling encoding v0.2.33
   Compiling matchers v0.1.0
   Compiling pest_meta v2.1.3
   Compiling want v0.3.0
   Compiling tracing-log v0.1.2
   Compiling aho-corasick v0.7.18
   Compiling twoway v0.2.2
   Compiling quote v1.0.10
   Compiling getrandom v0.2.3
   Compiling num_cpus v1.13.0
   Compiling signal-hook-registry v1.4.0
   Compiling mio v0.7.14
   Compiling time v0.1.44
   Compiling socket2 v0.4.2
   Compiling time v0.3.5
   Compiling mio v0.8.0
   Compiling dirs-sys v0.3.6
   Compiling hostname v0.3.1
   Compiling which v4.2.2
   Compiling actix-service v2.0.1
   Compiling crossbeam-channel v0.5.1
   Compiling idna v0.2.3
   Compiling quick-xml v0.22.0
   Compiling quote v0.6.13
   Compiling png v0.16.8
   Compiling bitvec v0.19.6
   Compiling regex v1.5.4
   Compiling rand_core v0.6.3
   Compiling parking_lot v0.11.2
   Compiling dirs v3.0.2
   Compiling rand_core v0.5.1
   Compiling prost-build v0.9.0
   Compiling prost-build v0.8.0
   Compiling mime_guess v2.0.3
   Compiling flate2 v1.0.22
   Compiling crypto-common v0.1.0
   Compiling block-buffer v0.10.0
   Compiling cipher v0.3.0
   Compiling syn v0.14.9
   Compiling pem v0.8.3
   Compiling hashbrown v0.11.2
   Compiling rand_chacha v0.3.1
   Compiling scheduled-thread-pool v0.2.5
   Compiling xdg v2.4.0
   Compiling webpki v0.22.0
   Compiling sct v0.7.0
   Compiling rand_pcg v0.2.1
   Compiling rand_chacha v0.2.2
error: failed to run custom build command for `prost-build v0.9.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/prost-build-e652ce969f5ee642/build-script-build` (exit status: 101)
  --- stderr
  thread 'main' panicked at 'Failed to find the protoc binary. The PROTOC environment variable is not set, there is no bundled protoc for this platform, and protoc is not in the PATH', /build/lemmy-server-0.15.1-vendor.tar.gz/prost-build/build.rs:105:10
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: build failed
error: builder for '/nix/store/v9by9zsgxid65laxgjcjpnaddhvv5zfq-lemmy-server-0.15.1.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling rand_chacha v0.2.2
       > error: failed to run custom build command for `prost-build v0.9.0`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/target/release/build/prost-build-e652ce969f5ee642/build-script-build` (exit status: 101)
       >   --- stderr
       >   thread 'main' panicked at 'Failed to find the protoc binary. The PROTOC environment variable is not set, there is no bundled protoc for this platform, and protoc is not in the PATH', /build/lemmy-server-0.15.1-vendor.tar.gz/prost-build/build.rs:105:10
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       > error: build failed
       For full logs, run 'nix log /nix/store/v9by9zsgxid65laxgjcjpnaddhvv5zfq-lemmy-server-0.15.1.drv'.
```
